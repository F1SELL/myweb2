package org.example.lab.controller;

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.lab.model.Params;
import org.example.lab.model.Result;
import org.example.lab.model.ResultsBean;
import org.example.lab.tools.ValidationResult;

import java.io.IOException;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;



@WebServlet(name = "AreaCheckServlet", value = "/area-check")
public class AreaCheckServlet extends HttpServlet {

    private final Set<Double> validRValues = Set.of(1.0, 1.5, 2.0, 2.5, 3.0);
    private final Set<Double> validYValues = Set.of(-5.0, -4.0, -3.0, -2.0, -1.0, 0.0, 1.0, 2.0, 3.0);


    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Params params = new Params();
        long timenow = System.currentTimeMillis();
        parseParams(params, request);
        ValidationResult result = validateParams(params);

        if (result.status()){

            boolean isHit = checkHit(params.x, params.y, params.r);
            long endtime = System.currentTimeMillis();
            Result record = new Result(params.x, params.y, params.r, isHit, Date.valueOf(LocalDate.now()), endtime - timenow);
            var session = request.getSession();
            ResultsBean resultsHistory = (ResultsBean) session.getAttribute("bean");
            if (resultsHistory == null){
                System.out.println("Creating NEW ResultsBean");
                resultsHistory = new ResultsBean();
                session.setAttribute("bean", resultsHistory);
            }
            else {

                System.out.println("ResultsBean results: " + resultsHistory.getResultsHistory());
            }
            resultsHistory.addElement(record);
            session.setAttribute("bean", resultsHistory);
            session.setAttribute("currentResult", record);
            session.setAttribute("action", "showPoint");
            Cookie sessionCookie = new Cookie("JSESSIONID", session.getId());
            sessionCookie.setPath(request.getContextPath());
            response.addCookie(sessionCookie);
            response.sendRedirect(request.getContextPath() + "/result.jsp");
        }
        else {

            var session = request.getSession();
            session.setAttribute("error", result.errorMessage());
            session.setAttribute("action", "error");
            Cookie sessionCookie = new Cookie("JSESSIONID", session.getId());
            sessionCookie.setPath(request.getContextPath());
            response.addCookie(sessionCookie);
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        }
    }

    private void parseParams(Params params, HttpServletRequest request){
        String xStr = request.getParameter("x");
        String yStr = request.getParameter("y");
        String rStr = request.getParameter("r");

        try {
            if (xStr != null) params.x = new BigDecimal(xStr);
            if (yStr != null) params.y = new BigDecimal(yStr);
            if (rStr != null) params.r = new BigDecimal(rStr);
        } catch (NumberFormatException e) {

        }
    }
    private  ValidationResult validateParams(Params params){
        if (params.r == null) {
            return new ValidationResult(false, "Parameter 'r' is missing or invalid.");
        }
        if (params.x == null) {
            return new ValidationResult(false, "Parameter 'x' is missing or invalid.");
        }
        if (params.y == null) {
            return new ValidationResult(false, "Parameter 'y' is missing or invalid.");
        }

        boolean validY = false;
        for (Double validYValue : validYValues) {
            BigDecimal validYBigDecimal = BigDecimal.valueOf(validYValue);
            if (params.y.compareTo(validYBigDecimal) == 0) {
                validY = true;
                break;
            }
        }
        if (!validY) {
            return new ValidationResult(false, "Invalid Y coordinate. Must be one of: " + validYValues);
        }

        BigDecimal minusFive = BigDecimal.valueOf(-3);
        BigDecimal five = BigDecimal.valueOf(3);
        if (params.x.compareTo(minusFive) <= 0 || params.x.compareTo(five) >= 0) {
            return new ValidationResult(false, "X coordinate must be between -3 and 3.");
        }

        boolean validR = false;
        for (Double validRValue : validRValues) {
            BigDecimal validRBigDecimal = BigDecimal.valueOf(validRValue);
            if (params.r.compareTo(validRBigDecimal) == 0) {
                validR = true;
                break;
            }
        }
        if (!validR) {
            return new ValidationResult(false, "Invalid R value. Must be one of: " + validRValues);
        }

        return new ValidationResult(true, null);
    }

    private static boolean checkHit(BigDecimal x, BigDecimal y, BigDecimal r) {
        BigDecimal zero = BigDecimal.ZERO;
        BigDecimal halfR = r.divide(BigDecimal.valueOf(2));
        if (x.compareTo(zero) <= 0 && x.compareTo(halfR.negate()) >= 0 &&
                y.compareTo(zero) >= 0 && y.compareTo(r) <= 0) {
            return true;
        }

        BigDecimal negativeHalfR = halfR.negate();

        if (x.compareTo(negativeHalfR) >= 0 && x.compareTo(zero) <= 0 &&
                y.compareTo(r.negate()) >= 0 && y.compareTo(zero) <= 0) {
            BigDecimal condition = x.multiply(BigDecimal.valueOf(-2)).subtract(r);
            if (y.compareTo(condition) >= 0) {
                return true;
            }
        }

        if (x.compareTo(zero) >= 0 && y.compareTo(zero) <= 0) {
            BigDecimal xSquared = x.multiply(x);
            BigDecimal ySquared = y.multiply(y);
            BigDecimal quarterRSquared = halfR.multiply(halfR);

            BigDecimal sumSquares = xSquared.add(ySquared);
            if (sumSquares.compareTo(quarterRSquared) <= 0) {
                return true;
            }
        }

        return false;
    }
}
