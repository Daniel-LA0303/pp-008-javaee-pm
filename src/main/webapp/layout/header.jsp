<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="icon" href="${pageContext.request.contextPath}/img/icon.png" type="image/x-icon">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/global.css">
  <script src="${pageContext.request.contextPath}/js/jquerymin.js"></script>
  <script src="${pageContext.request.contextPath}/js/utils.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
  <title>Project Management</title>
</head>
<body>
  <!-- Navbar -->
  <nav class="bg-white border-b border-gray-200 px-4 sm:px-6 lg:px-10 py-3">
      <div class="flex items-center justify-between max-w-7xl mx-auto">
        <!-- Logo + Título -->
        <div class="flex items-center gap-4">
          <div class="text-primary-600 cursor-pointer">
            <img src="${pageContext.request.contextPath}/img/icon.png" alt="Logo" class="h-8 w-8">
          </div>
          <a href="${pageContext.request.contextPath}/home" class="text-gray-700 text-lg tracking-tight">
            Project Management
          </a>
        </div>

        <!-- Menu y botones -->
        <div class="flex items-center">
          <!-- Desktop Menu -->
          <ul class="hidden md:flex items-center gap-2" id="authButtonContainer">
            <li>
              <a href="${pageContext.request.contextPath}/home" class="text-gray-600 hover:text-primary-600 text-sm font-medium px-4 py-2 rounded-md transition-colors bg-gray-100 hover:bg-gray-300">
                Home
              </a>
            </li>
          </ul>

          <!-- Mobile Menu Button -->
          <div class="md:hidden">
            <button id="mobileMenuButton" class="inline-flex items-center justify-center p-2 rounded-md text-gray-600 hover:text-primary-600 hover:bg-gray-200 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary-500">
              <span class="sr-only">Open main menu</span>
              <!-- Icono hamburguesa -->
              <svg class="h-6 w-6" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/>
              </svg>
            </button>
          </div>
        </div>
      </div>

      <!-- Mobile Menu -->
      <div class="md:hidden hidden" id="mobileMenu">
        <ul class="px-2 pt-2 pb-3 space-y-1" id="authButtonContainerMobile">
          <li>
            <a href="${pageContext.request.contextPath}/home" class="block text-gray-600 hover:text-primary-600 text-sm font-medium px-4 py-2 rounded-md transition-colors bg-gray-100 hover:bg-gray-300">
              Home
            </a>
          </li>
        </ul>
      </div>
    </nav>

	<script>
	   // Obtener elementos
	   const mobileMenuButton = document.getElementById('mobileMenuButton');
	   const mobileMenu = document.getElementById('mobileMenu');

	   // Toggle menu mobile
	   mobileMenuButton.addEventListener('click', () => {
	     mobileMenu.classList.toggle('hidden');
	   });

	   // Manejo Auth buttons (desktop)
	   const email = getCookie('email');
	   const authButtonContainer = document.getElementById('authButtonContainer');
	   const authButtonContainerMobile = document.getElementById('authButtonContainerMobile');

	   function renderAuthButtons(container) {
	     if (email) {
	       container.insertAdjacentHTML("beforeend",
	         '<li><a href="${pageContext.request.contextPath}/principal" class="text-gray-600 hover:text-primary-600 bg-gray-100 hover:bg-gray-300 text-sm font-medium px-4 py-2 rounded-md transition-colors block">My Projects</a></li>' +
	         '<li><p class="text-black text-sm px-4 py-2">Welcome: <span class="text-xs text-gray-400">' + email + '</span></p></li>' +
	         '<li><a id="logoutButton" href="#" class="text-red-700 bg-red-200 hover:bg-red-300 hover:text-red-800 text-sm font-medium px-4 py-2 rounded-md transition-colors block">Logout</a></li>'
	       );
	     } else {
	       container.insertAdjacentHTML("beforeend",
	         '<li><a href="${pageContext.request.contextPath}/login" class="text-gray-600 hover:text-primary-600 text-sm font-medium px-4 py-2 rounded-md transition-colors block">Login</a></li>'
	       );
	     }
	   }

	   renderAuthButtons(authButtonContainer);
	   renderAuthButtons(authButtonContainerMobile);

	   // Evento logout
	   document.addEventListener('click', function(e){
	     if(e.target && e.target.id === 'logoutButton'){
	       e.preventDefault();
	       $.ajax({
	         url: '${pageContext.request.contextPath}/logout',
	         type: 'GET',
	         success: function () {
	           document.cookie = "email=; path=/; expires=Thu, 01 Jan 1970 00:00:00 UTC;";
	           window.location.href = '${pageContext.request.contextPath}/login';
	         },
	         error: function (xhr, status, error) {
	           console.error("Error en el cierre de sesión:", error);
	         }
	       });
	     }
	   });
	 </script>


	