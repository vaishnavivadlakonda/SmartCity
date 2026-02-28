package com.Servlet;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonArray;
import java.io.*;
import java.net.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class CityNewsServlet extends HttpServlet {
	
	 private static final String API_KEY = "e157c9598f284fe8bbacafb2cfce9edc"; // Your API Key
	    private static final String BASE_URL = "https://newsapi.org/v2/everything?apiKey=" + API_KEY;

	    @Override
	    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        String city = request.getParameter("city"); // Get city from user input

	        if (city != null && !city.isEmpty()) {
	            String newsJson = fetchCityNews(city); // Fetch news from API
	            request.setAttribute("newsJson", newsJson); // Send the news data to JSP
	            request.getRequestDispatcher("cityNews.jsp").forward(request, response); // Forward to JSP
	        } else {
	            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "City parameter is missing");
	        }
	    }

	    private String fetchCityNews(String city) throws IOException {
	        // Construct the URL with query parameters
	        String apiUrl = BASE_URL + "&q=" + URLEncoder.encode(city, "UTF-8") + "&from=2025-04-04&sortBy=popularity";

	        // Open connection and fetch news
	        URL url = new URL(apiUrl);
	        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
	        connection.setRequestMethod("GET");

	        try (BufferedReader reader = new BufferedReader(new InputStreamReader(connection.getInputStream()))) {
	            StringBuilder response = new StringBuilder();
	            String line;
	            while ((line = reader.readLine()) != null) {
	                response.append(line);
	            }

	            // Parse the response using Gson
	            Gson gson = new Gson();
	            JsonObject responseObject = gson.fromJson(response.toString(), JsonObject.class);
	            JsonArray articles = responseObject.getAsJsonArray("articles");

	            // Create a result JSON object to send to JSP
	            JsonObject result = new JsonObject();
	            result.add("articles", articles);
	            return gson.toJson(result); // Return the news as JSON
	        }
	    }
	}