package org.example.lab.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import java.util.Objects;

public class Result implements Serializable {
    private static final long serialVersionUID = 1L;
    private final BigDecimal x;
    private final BigDecimal y;
    private final BigDecimal r;
    private final boolean isHit;
    private final Date currentTime;
    private final double executionTime;

    public Result(BigDecimal x, BigDecimal y, BigDecimal r, boolean isHit, Date currentTime, double executionTime) {
        this.x = x;
        this.y = y;
        this.r = r;
        this.isHit = isHit;
        this.currentTime = currentTime;
        this.executionTime = executionTime;
    }


    public BigDecimal getX() {
        return x;
    }

    public BigDecimal getR() {
        return r;
    }

    public BigDecimal getY() {
        return y;
    }

    public boolean isHit() {
        return isHit;
    }

    public Date getCurrentTime() {
        return currentTime;
    }

    public double getExecutionTime() {
        return executionTime;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Result point = (Result) o;
        return x == point.x && y.compareTo(point.y) == 0 && r == point.r;
    }

    @Override
    public int hashCode() {
        return Objects.hash(x, y, r);
    }

    @Override
    public String toString() {
        return "Point{" +
                "x=" + x +
                ", y=" + y +
                ", r=" + r +
                ", isInArea=" + isHit +
                '}';
    }

}
