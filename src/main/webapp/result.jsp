<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.example.lab.model.ResultsBean" %>
<%@ page import="org.example.lab.model.Result" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Результат проверки - Лаба1</title>
    <link rel="stylesheet" href="stylesheet/style.css">
    <link rel="stylesheet" href="stylesheet/result-style.css">
</head>
<body>
    <%
        // Отладочная информация
        System.out.println("=== JSP SESSION DEBUG ===");
        System.out.println("Session ID: " + (session != null ? session.getId() : "null"));
        System.out.println("Session isNew: " + (session != null ? session.isNew() : "null"));

        if (session != null) {
            Result currentResult = (Result) session.getAttribute("currentResult");
            ResultsBean resultsBean = (ResultsBean) session.getAttribute("bean");


            System.out.println("Bean class: " + resultsBean.getClass());
            System.out.println("Bean results: " + resultsBean.getResultsHistory());
            System.out.println("Bean results size: " + (resultsBean.getResultsHistory() != null ? resultsBean.getResultsHistory().size() : "null"));

        }
        %>
    <header>
        <div id="header-container">
            <h1>Лабораторная работа №1 - Результат</h1>
            <p><span class="pretext">Группа:</span> <span class="article-text">P3209</span></p>
            <p><span class="pretext">Вариант:</span> <span class="article-text">12351</span></p>
            <p><span class="pretext">Выполнил:</span> <a href="https://t.me/houp_lo">Фадин Константин Алексеевич</a></p>
        </div>
    </header>

    <main>
        <!-- Секция с результатом текущей проверки -->
        <section id="current-result-section">
            <h2>Результат проверки попадания точки</h2>
            <div class="result-container">
                <table id="current-result-table">
                    <thead>
                        <tr>
                            <th colspan="2">Параметры проверки</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        Result currentResult = (Result) request.getSession().getAttribute("currentResult");
                        if (currentResult != null) {
                        %>
                        <tr>
                            <td class="param-name">Координата X:</td>
                            <td class="param-value"><%= currentResult.getX() %></td>
                        </tr>
                        <tr>
                            <td class="param-name">Координата Y:</td>
                            <td class="param-value"><%= currentResult.getY() %></td>
                        </tr>
                        <tr>
                            <td class="param-name">Радиус R:</td>
                            <td class="param-value"><%= currentResult.getR() %></td>
                        </tr>
                        <tr>
                            <td class="param-name">Результат:</td>
                            <td class="param-value <%= currentResult.isHit() ? "hit" : "miss" %>">
                                <%= currentResult.isHit() ? "Попадание" : "Промах" %>
                            </td>
                        </tr>
                        <tr>
                            <td class="param-name">Время выполнения:</td>
                            <td class="param-value"><%= currentResult.getExecutionTime() %> ms</td>
                        </tr>
                        <% } else { %>
                        <tr>
                            <td colspan="2" style="color: red; text-align: center;">
                                Ошибка: данные результата не найдены
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </section>

        <section id="result-section">
            <h2>История проверок</h2>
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
                    <tbody>
                        <%
                        ResultsBean resultsBean = (ResultsBean) request.getSession().getAttribute("bean");
                        if (resultsBean != null) {
                            for (Result el: resultsBean.getResultsHistory()){
                        %>
                        <tr>
                            <td><%= el.getX() %></td>
                            <td><%= el.getY() %></td>
                            <td><%= el.getR() %></td>
                            <td id="hit" class="<%= el.isHit() ? "hit" : "miss" %>">
                                <%= el.isHit() ? "Попадание" : "Промах" %>
                            </td>
                            <td><%= el.getCurrentTime() %></td>
                            <td><%= el.getExecutionTime() %></td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="6" style="text-align: center; color: #86C323;">
                                История проверок пуста
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </section>
        <section id="navigation-section">
            <div class="navigation-container">
                <%
                if (currentResult != null) {
                %>
                    <a href="index.jsp" class="nav-button">Вернуться к форме ввода</a>

                <%
                } else {
                %>
                    <a href="index.jsp" class="nav-button">Вернуться к форме ввода</a>
                <%
                }
                %>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2025 Макан - лучший рэпер, ну посудите сами... Все права защищены.</p>
    </footer>

    <div id="notification-container">
        <div id="notification">
            <div id="notification-message"></div>
            <button id="notification-close">OK</button>
        </div>
    </div>
    <audio id="click-sound" src="click.mp3" preload="auto"></audio>
    <audio id="hit-sound1" src="max.mp3" preload="auto"></audio>
    <audio id="hit-sound2" src="gol.mp3" preload="auto"></audio>
    <audio id="hit-sound3" src="bomboclat.mp3" preload="auto"></audio>
    <audio id="miss-sound1" src="comeon.mp3" preload="auto"></audio>
    <audio id="miss-sound2" src="privet.mp3" preload="auto"></audio>
     <audio id="miss-sound3" src="chibins.mp3" preload="auto"></audio>
    <script src="scriptik.js"></script>
</body>
</html>
