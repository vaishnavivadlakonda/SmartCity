package com.Servlet;

import java.io.IOException;




import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.*;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
/**
 * Servlet implementation class city
 */
@WebServlet("/city")
public class city extends HttpServlet {
	private static final Map<String, String> cityData = new HashMap<>();
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public city() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    // Static block to initialize city data
    static {
        cityData.put("hyderabad", "Hyderabad is known for its rich history, diverse culture, and delicious cuisine. Famous landmarks include the Charminar and the Golkonda Fort.");
        cityData.put("bangalore", "Bangalore, also known as Bengaluru, is the tech capital of India, with a vibrant IT industry and a pleasant climate.");
        cityData.put("mumbai", "Mumbai, the financial capital of India, is known for its vibrant film industry (Bollywood), historic landmarks like the Gateway of India, and bustling markets.");
        cityData.put("delhi", "Delhi, the capital of India, is rich in history, with famous landmarks such as the Red Fort, India Gate, and Qutub Minar.");
        cityData.put("chennai", "Chennai is a major cultural, economic, and educational center in South India. Known for its beaches, temples, and the famous Marina Beach.");
        cityData.put("kolkata", "Kolkata, known as the City of Joy, is rich in colonial architecture, cultural heritage, and is home to the famous Howrah Bridge and Victoria Memorial.");
        cityData.put("jaipur", "Jaipur, also known as the Pink City, is famous for its historic forts, palaces, and vibrant culture. Key landmarks include the Hawa Mahal and Amber Fort.");
        cityData.put("goa", "Goa, a popular beach destination, is known for its beautiful coastline, vibrant nightlife, and Portuguese colonial architecture.");
        cityData.put("pune", "Pune is a major educational and cultural hub, known for its rich history and proximity to hill stations and forts.");
        cityData.put("lucknow", "Lucknow is known for its Mughal heritage, historical monuments, and delicious Awadhi cuisine, especially kebabs.");
        
        // Foreign cities
        cityData.put("new york", "New York, known as 'The Big Apple', is a global city famous for its skyline, landmarks such as the Statue of Liberty, and cultural diversity.");
        cityData.put("paris", "Paris, the capital of France, is famous for its romantic atmosphere, iconic landmarks such as the Eiffel Tower, Louvre Museum, and its vibrant arts scene.");
        cityData.put("tokyo", "Tokyo, the capital of Japan, is a bustling metropolis known for its futuristic technology, traditional temples, and popular districts like Shibuya and Shinjuku.");
        cityData.put("london", "London, the capital of the UK, is known for its historical landmarks like the Tower of London, Big Ben, Buckingham Palace, and its cultural institutions.");
        cityData.put("sydney", "Sydney is a vibrant city in Australia, known for its stunning harbor, the Sydney Opera House, and its beaches like Bondi Beach.");
        cityData.put("dubai", "Dubai, a major city in the UAE, is known for its modern architecture, luxury shopping, and attractions like the Burj Khalifa and Palm Jumeirah.");
        cityData.put("rome", "Rome, the capital of Italy, is famous for its ancient history, including landmarks such as the Colosseum, Roman Forum, and Vatican City.");
        cityData.put("barcelona", "Barcelona, a major city in Spain, is known for its unique architecture by Antoni Gaudí, including the Sagrada Família and Park Güell.");
        cityData.put("beijing", "Beijing, the capital of China, is known for its rich history, including the Great Wall of China, the Forbidden City, and the Temple of Heaven.");
        cityData.put("bangkok", "Bangkok, the capital of Thailand, is famous for its vibrant street life, temples, and the Grand Palace.");
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 // Get the city and cityType parameters from the request
        String[] cityNames = request.getParameterValues("city");
        String cityType = request.getParameter("cityType");

        // List to store valid city info
        StringBuilder cityInfo = new StringBuilder();

        // Ensure we have a valid cityType
        if (cityType != null && cityNames != null) {
            for (String cityName : cityNames) {
                if ("indian".equals(cityType)) {
                    // Process Indian Cities only
                    if (isIndianCity(cityName)) {
                        cityInfo.append(getIndianCityInfo(cityName));
                    }
                } else if ("foreign".equals(cityType)) {
                    // Process Foreign Cities only
                    if (isForeignCity(cityName)) {
                        cityInfo.append(getForeignCityInfo(cityName));
                    }
                }
            }
        }

        // If no city info, handle the case (could add a message like "No valid city selected")
        if (cityInfo.length() == 0) {
            cityInfo.append("No valid cities selected for the given type.");
        }

        // Set the city information as a request attribute to display on the JSP
        request.setAttribute("cityInfo", cityInfo.toString());

        // Forward the request to a JSP page to display the information
        RequestDispatcher dispatcher = request.getRequestDispatcher("cityInfo.jsp");
        dispatcher.forward(request, response);
    }

    // Helper method to check if a city is an Indian city
    private boolean isIndianCity(String city) {
        return city.equals("Hyderabad") || city.equals("Bangalore") || city.equals("Mumbai") || 
               city.equals("Delhi") || city.equals("Chennai") || city.equals("Kolkata") || 
               city.equals("Jaipur") || city.equals("Goa") || city.equals("Pune") || 
               city.equals("Lucknow");
    }

    // Helper method to get information about Indian cities
    private String getIndianCityInfo(String city) {
        switch (city) {
        case "Hyderabad": return "Hyderabad is known for its rich history and culture. It is famous for the Charminar, Golconda Fort, and Hyderabadi Biryani.";
        case "Bangalore": return "Bangalore is the tech capital of India, known for its IT hubs, pleasant weather, and vibrant pub culture.";
        case "Mumbai": return "Mumbai is the financial capital of India, home to Bollywood, and known for the Gateway of India, Marine Drive, and vibrant street food culture.";
        case "Delhi": return "Delhi is the capital of India, rich in history, with famous monuments like the Red Fort, Qutub Minar, and India Gate.";
        case "Chennai": return "Chennai is known for its cultural heritage, including classical dance forms like Bharatanatyam, and a thriving music scene. It’s also famous for its Marina Beach.";
        case "Kolkata": return "Kolkata is known for its colonial architecture, intellectual history, and festivals like Durga Puja. The city boasts of iconic places like the Howrah Bridge and Victoria Memorial.";
        case "Jaipur": return "Jaipur, the capital of Rajasthan, is famous for its palaces, forts, and vibrant bazaars. Key attractions include the Amber Fort, City Palace, and Hawa Mahal.";
        case "Goa": return "Goa is famous for its beautiful beaches, nightlife, and Portuguese-influenced architecture. It’s a popular destination for both relaxation and adventure sports.";
        case "Pune": return "Pune is known for its educational institutions, rich cultural heritage, and pleasant climate. The city is also a growing IT hub and has many green spaces.";
        case "Lucknow": return "Lucknow is famous for its Mughal architecture, Awadhi cuisine, and traditional dance and music. Landmark sites include Bara Imambara and Rumi Darwaza.";
        case "Ahmedabad": return "Ahmedabad is the largest city in Gujarat, known for its textile industry, vibrant culture, and historic sites like the Sabarmati Ashram and Sidi Saiyyed Mosque.";
        case "Surat": return "Surat is known for its textile industry, particularly diamond cutting and trading. The city also boasts beautiful beaches like Dumas Beach and historic landmarks like Surat Castle.";
        case "Chandigarh": return "Chandigarh is a modern city, known for its urban design, clean streets, and green spaces. It’s also famous for Sukhna Lake and Rock Garden.";
        case "Indore": return "Indore is known for its food culture, especially street food. The city is also home to important educational institutions and was named the cleanest city in India.";
        case "Varanasi": return "Varanasi, one of the oldest living cities in the world, is famous for its ghats on the Ganges River, ancient temples, and vibrant spiritual life.";
        case "Agra": return "Agra is home to the iconic Taj Mahal, a UNESCO World Heritage site. It is also known for its Mughal architecture, including the Agra Fort and Fatehpur Sikri.";
        case "Mysuru": return "Mysuru is famous for its royal heritage, Mysore Palace, and Dasara festival. The city is also known for its silk sarees and sandalwood products.";
      
        case "Nagpur": return "Nagpur is known for its oranges and as the geographic center of India. The city also has cultural attractions like the Nagpur Central Museum and the Sitabuldi Fort.";
        case "Bhopal": return "Bhopal is known for its lakes, including the Upper Lake and Lower Lake. It also has historical sites such as the Taj-ul-Masajid and the Bhopal Museum.";
        case "Rajkot": return "Rajkot is known for its traditional handicrafts, including Bandhnis and Patolas. The city is also known for the Watson Museum and the Rotary Dolls Museum.";
        case "Kochi": return "Kochi is known for its natural beauty, backwaters, historic Fort Kochi area, and vibrant art scene. It also has a rich colonial history with Dutch, Portuguese, and British influences.";
        case "Tirupati": return "Tirupati is one of the most famous pilgrimage sites in India, known for the Venkateswara Temple. It also has scenic landscapes and the nearby Tirumala hills.";
        case "Ranchi": return "Ranchi is known for its natural beauty, including waterfalls like Hundru Falls and Jonha Falls. The city also serves as the capital of Jharkhand.";
        case "Guwahati": return "Guwahati is the largest city in Assam and serves as the gateway to the Northeast. The city is known for its temples, especially the Kamakhya Temple, and the Brahmaputra River.";
        case "Patna": return "Patna, the capital of Bihar, is a historical city, known for the ancient Mahavir Mandir, Patna Sahib Gurudwara, and the ruins of Nalanda University.";
        case "Dehradun": return "Dehradun is the capital of Uttarakhand, known for its scenic views of the Himalayas, and is home to prestigious institutions like the Indian Military Academy.";
        case "Shimla": return "Shimla is a famous hill station and the capital of Himachal Pradesh, known for its colonial architecture, pleasant weather, and scenic views of the surrounding mountains.";
        case "Leh": return "Leh is a high-altitude city in the Ladakh region of Jammu & Kashmir, known for its Buddhist monasteries, stunning landscapes, and trekking routes.";
        case "Shillong": return "Shillong, known as the ‘Scotland of the East,’ is famous for its beautiful hills, lakes, and waterfalls, as well as its unique culture and music scene.";
        case "Bhubaneswar": return "Bhubaneswar is the capital of Odisha, known for its ancient temples, including Lingaraj Temple, and its historical importance in the Kalinga dynasty.";
        case "Udaipur": return "Udaipur is known as the ‘City of Lakes,’ famous for its beautiful palaces like the City Palace and the serene Lake Pichola. The city is also renowned for its romantic ambiance.";
        default: return "City information not available.";
    }
    }

    // Helper method to check if a city is a Foreign city
    private boolean isForeignCity(String city) {
        return city.equals("New York") || city.equals("Paris") || city.equals("Tokyo") ||
               city.equals("London") || city.equals("Sydney") || city.equals("Dubai") ||
               city.equals("Rome") || city.equals("Barcelona") || city.equals("Beijing") ||
               city.equals("Bangkok");
    }

    // Helper method to get information about Foreign cities
    private String getForeignCityInfo(String city) {
        switch (city) {
        case "New York": return "New York is famous for Times Square, Central Park, and its iconic skyscrapers like the Empire State Building. It is also a global hub for finance, entertainment, and culture.";
        case "Paris": return "Paris is known for its Eiffel Tower, art museums like the Louvre, and its historical architecture. The city is a global center for fashion, food, and culture.";
        case "Tokyo": return "Tokyo is famous for its tech, fashion, and culture. Landmarks include the Tokyo Tower, Shibuya Crossing, and its unique blend of traditional shrines and modern skyscrapers.";
        case "London": return "London is known for its rich history, landmarks like Big Ben, the Tower of London, and the Thames River. It’s also home to world-class museums, theaters, and royal palaces.";
        case "Sydney": return "Sydney is famous for its Opera House, Harbour Bridge, and beautiful beaches like Bondi Beach. It’s known for its outdoor lifestyle and vibrant arts scene.";
        case "Dubai": return "Dubai is famous for its futuristic architecture, luxury shopping, and landmarks like the Burj Khalifa, the tallest building in the world. The city also features man-made islands and extravagant hotels.";
        case "Rome": return "Rome is known for its ancient history, the Colosseum, the Roman Forum, and the Vatican City. It is a city steeped in culture and home to iconic landmarks like the Pantheon and St. Peter's Basilica.";
        case "Barcelona": return "Barcelona is famous for its unique art and architecture, especially works by Antoni Gaudí like the Sagrada Familia and Park Güell. The city is also known for its beaches, vibrant culture, and tapas bars.";
        case "Beijing": return "Beijing is known for its historical landmarks such as the Great Wall of China, the Forbidden City, and the Temple of Heaven. It is also a modern political and cultural hub.";
        //case "Bangkok": return "Bangkok is famous for its vibrant street life, grand palaces, and cultural landmarks such as the Grand Palace, Wat Arun, and Wat Phra Kaew. It’s a bustling metropolis known for its nightlife and markets.";
       // case "Los Angeles": return "Los Angeles is known for Hollywood, its entertainment industry, beautiful beaches, and landmarks such as the Hollywood Sign, Venice Beach, and the Getty Museum.";
        case "Berlin": return "Berlin is known for its art scene, historical sites like the Berlin Wall, Brandenburg Gate, and its vibrant culture. It’s also a hub for tech startups and creative industries.";
        case "Amsterdam": return "Amsterdam is known for its canals, cycling culture, museums such as the Rijksmuseum, and landmarks like Anne Frank’s House. It’s a city famous for its artistic heritage and liberal culture.";
        case "Moscow": return "Moscow, the capital of Russia, is famous for its Kremlin, Red Square, and St. Basil’s Cathedral. It’s a city with a rich history and plays a major role in global politics and culture.";
        case "Cape Town": return "Cape Town is known for its stunning scenery, including Table Mountain and the Cape of Good Hope. It’s famous for its beaches, vineyards, and vibrant cultural scene.";
        case "Toronto": return "Toronto is Canada’s largest city, known for its multiculturalism, CN Tower, and as a major financial and cultural hub. It’s home to numerous theaters, museums, and art galleries.";
        case "Rio de Janeiro": return "Rio de Janeiro is famous for its carnival, Copacabana Beach, Christ the Redeemer statue, and Sugarloaf Mountain. The city has a vibrant culture and a love for samba music.";
        case "Hong Kong": return "Hong Kong is a global financial center, known for its impressive skyline, Victoria Harbour, and its vibrant food scene. It blends Eastern and Western cultures seamlessly.";
        case "Istanbul": return "Istanbul is famous for its rich history, including landmarks like the Hagia Sophia, Blue Mosque, and Topkapi Palace. It is a city that straddles both Europe and Asia.";
        case "Seoul": return "Seoul, the capital of South Korea, is known for its technology, palaces like Gyeongbokgung, and vibrant pop culture. The city is also famous for its shopping districts and delicious cuisine.";
        case "Singapore": return "Singapore is known for its futuristic skyline, Gardens by the Bay, Marina Bay Sands, and as a global financial hub. The city-state is also famous for its cleanliness and high standard of living.";
        case "Bangkok": return "Bangkok is famous for its vibrant street life, grand palaces, and cultural landmarks such as the Grand Palace, Wat Arun, and Wat Phra Kaew. It’s a bustling metropolis known for its nightlife and markets.";
        case "Los Angeles": return "Los Angeles is known for Hollywood, its entertainment industry, beautiful beaches, and landmarks such as the Hollywood Sign, Venice Beach, and the Getty Museum.";
        //case "Dubai": return "Dubai is famous for its futuristic architecture, luxury shopping, and landmarks like the Burj Khalifa, the tallest building in the world. The city also features man-made islands and extravagant hotels.";
        default: return "Information not available for " + city;
    }
    }

	
	




	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
