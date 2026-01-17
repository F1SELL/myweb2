<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.example.lab.model.ResultsBean" %>
<%@ page import="org.example.lab.model.Result" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Лаба1</title>
    <link rel="stylesheet" href="stylesheet/style.css">
</head>
<body>
    <header>
        <div id="header-container">
            <h1>Лабораторная работа №1</h1>
            <p><span class="pretext">Группа:</span> <span class="article-text">P3209</span></p>
            <p><span class="pretext">Вариант:</span> <span class="article-text">12351</span></p>
            <p><span class="pretext">Выполнил:</span> <a href="https://t.me/houp_lo">Фадин Константин Алексеевич</a></p>
        </div>
    </header>
    <main>
        <div id="main-section">
            <section id="input-section">
                <h2>Ввод данных</h2>
                <form id="input-form" action="controller" method="GET">
                    <div id = "x-container">
                        <label for="x-input" class="form-text">Координата X:</label>
                        <input name = "x" type="text" id="x-input" placeholder="Диапазон (3;3)" required>
                        <div class="error-message" id="error-message"></div>
                    </div>

                    <label class="form-text">Координата Y:</label>
                    <div class="radio-group" id="r-buttons">
                        <label class="radio-label">
                            <input type="radio" name="y" value="-5" class="radio-button" required> -5
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="-4" class="radio-button"> -4
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="-3" class="radio-button"> -3
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="-2" class="radio-button"> -2
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="-1" class="radio-button"> -1
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="0" class="radio-button" required> 0
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="1" class="radio-button"> 1
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="2" class="radio-button"> 2
                        </label>
                        <label class="radio-label">
                            <input type="radio" name="y" value="3" class="radio-button"> 3
                        </label>
                    </div>


                    <label for="r-input" class="form-text">Радиус R:</label>
                    <select id="r-input" name = "r" required>
                        <option value="" disabled selected>Выберите R:</option>
                        <option value="1">1</option>
                        <option value="1.5">1.5</option>
                        <option value="2">2</option>
                        <option value="2.5">2.5</option>
                        <option value="3">3</option>
                    </select>


                    <button type="submit">Проверить</button>
                </form>

            </section>
            <section id="graph-section">
                <h2>Декартова система координат</h2>

                    <div class="canvas-container">
                    <canvas id="coordinate-plane" width="400" height="400"></canvas></div>

            </section>
        </div>
        <section id="result-section">
            <h2>Записи попыток</h2>
            <div class="table-container">
                <table id="result-table">
                    <thead>
                        <tr>
                            <th>X</th>
                            <th>Y</th>
                            <th>R</th>
                            <th>Статус</th>
                            <th>Время запроса</th>
                            <th>Время выполнения (ms)</th>
                        </tr>
                    </thead>
                    <tbody id="results-body">
                    <% ResultsBean resultsBean = (ResultsBean) request.getSession().getAttribute("bean");
                    if (resultsBean != null) {
                        for (Result el: resultsBean.getResultsHistory()){%>
                    <tr>
                       <td>
                            <%= el.getX() %>
                      </td>
                      <td>
                        <%= el.getY() %>
                      </td>
                      <td>
                        <%= el.getR() %>
                      </td>
                      <td>
                        <%= el.isHit() ? "<span class=\"success\">Попадание</span>"
                          : "<span class=\"fail\">Промах</span>" %>
                      </td>
                      <td>
                          <%= el.getCurrentTime() %>
                      </td>
                      <td>
                          <%= el.getExecutionTime() %>
                       </td>
                    </tr>
                    <% }
                    }%>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <script src="script.js"></script>
    <script>
        <%
        String action = (String) session.getAttribute("action");
        Result pointToShow = (Result) session.getAttribute("currentResult");

        if ("error".equals(action)) {
        %>
            window.serverData = {
                action: "<%= session.getAttribute("action") %>",
                errorMessage: "<%= session.getAttribute("error") %>"
            };
            <%
            session.removeAttribute("action");
            session.removeAttribute("error");
            %>
        <%
        } else if (pointToShow != null) {
        %>
            window.serverData = {
                action: "showPoint",
                pointToShow: {
                    x: <%= pointToShow.getX() %>,
                    y: <%= pointToShow.getY() %>,
                    r: <%= pointToShow.getR() %>,
                    hit: <%= pointToShow.isHit() %>
                }
            };
            <%
            session.removeAttribute("currentResult");
            %>
        <%
        } else {
        %>
            window.serverData = null;
        <%
        }
        %>
    </script>
    <footer>
        <p>&copy; 2025 Макан - лучший рэпер, ну посудите сами... Все права защищены.</p>
    </footer>
    <div id="notification-container">
    <div id="notification">
        <div id="notification-message"></div>
        <button id="notification-close">OK</button>
    </div>
</div>
</body>
</html>