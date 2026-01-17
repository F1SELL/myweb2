package org.example.lab.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class ResultsBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private List<Result> resultsHistory;

    public ResultsBean(){
        this.resultsHistory = new ArrayList<>();
    }

    public List<Result> getResultsHistory(){
        return resultsHistory;
    }

    public void addElement(Result result){
        resultsHistory.add(result);
    }

    public void clearHistory(){
        resultsHistory.clear();
    }

    public int getSize(){
        return resultsHistory.size();
    }
}