<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="layout/header.jsp"/>

	<div class="relative min-h-[calc(100vh-64px)] flex items-center justify-center bg-gray-50 p-4 sm:p-6 lg:p-8">
	  <div class="absolute inset-0 bg-gradient-to-br from-white via-white/80 to-transparent"></div>
	
	  <div class="relative w-full max-w-md bg-white p-8 sm:p-10 lg:p-12 rounded-2xl shadow-2xl transition-all duration-300 ease-in-out hover:shadow-lg">
	    
	    <!-- Header -->
	    <div class="text-center mb-8">
	      <h1 class="text-3xl sm:text-4xl font-bold text-gray-900 tracking-tight">Register Here</h1>
	      <p class="mt-2 text-sm sm:text-base text-gray-600">Create your account to manage your projects.</p>
	    </div>
	
	    <!-- Form -->
	    <form action="#" class="space-y-6" method="POST">
	      
	      <!-- Username -->
	      <div>
	        <label class="block text-sm font-medium text-gray-900" for="username">Username</label>
	        <div class="mt-1">
	          <input id="username" name="username" type="text" required
	            placeholder="Email or Phone"
	            class="appearance-none block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm 
	                   placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-indigo-500 
	                   focus:border-transparent sm:text-sm transition duration-200"/>
	        </div>
	      </div>
	
	      <!-- Email -->
	      <div>
	        <label class="block text-sm font-medium text-gray-900" for="email">Email</label>
	        <div class="mt-1">
	          <input id="email" name="email" type="email" required
	            placeholder="example@example.com"
	            class="appearance-none block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm 
	                   placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-indigo-500 
	                   focus:border-transparent sm:text-sm transition duration-200"/>
	        </div>
	      </div>
	
	      <!-- Password -->
	      <div>
	        <label class="block text-sm font-medium text-gray-900" for="password">Password</label>
	        <div class="mt-1">
	          <input id="password" name="password" type="password" required
	            placeholder="Password"
	            class="appearance-none block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm 
	                   placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-indigo-500 
	                   focus:border-transparent sm:text-sm transition duration-200"/>
	        </div>
	      </div>
	
	      <!-- Submit -->
	      <div>
	        <button id="submitLogin" type="button"
	          class="w-full flex justify-center py-3 px-4 border border-transparent rounded-lg shadow-sm 
	                 text-sm font-medium text-white bg-indigo-600 hover:bg-indigo-700 
	                 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 
	                 transition-transform duration-200 transform hover:scale-105">
	          Register
	        </button>
	      </div>
	    </form>
	
	    <!-- Login link -->
	    <p class="mt-8 text-center text-sm text-gray-600">
	      Already have an account?
	      <a href="${pageContext.request.contextPath}/login" 
	         class="font-medium text-indigo-600 hover:text-indigo-700 transition duration-200">
	        Log in
	      </a>
	    </p>
	  </div>
	</div>

    
    <script type="text/javascript">
	    $(document).ready(function () {
	        $("#submitLogin").click(function (event) {
	            event.preventDefault();
	
	            var username = $("#username").val();
	            var password = $("#password").val();
	            var email = $("#email").val();
	
	            $(".text-danger").remove();
	
	            $.ajax({
	                url: "/app-pm/register",
	                type: "POST",
	                contentType: "application/x-www-form-urlencoded",
	                data: {
	                    username: username,
	                    password: password,
	                    email: email
	                },
	                success: function (response) {
	                    console.log("Registro exitoso:", response);
	                    window.location.href = "/app-pm/principal.html"; 
	                },
	                error: function (xhr) {
	                    if (xhr.status === 400) { 
	                    	console.log(xhr.status);
	                        var errors = JSON.parse(xhr.responseText);
	                        
	                        if (errors.username) {
	                            $("#username").before('<p class="text-danger">' + errors.username + '</p>');
	                        }
	                        if (errors.email) {
	                            $("#email").before('<p class="text-danger">' + errors.email + '</p>');
	                        }
	                        if (errors.password) {
	                            $("#password").before('<p class="text-danger">' + errors.password + '</p>');
	                        }
	                    }else if (xhr.status === 409) {                       
	                        $(".text-danger").remove();
	
	                        $("#email").after('<p class="text-danger">This email already exists</p>');
	                    } else {
	                        console.error("Error en el registro:", xhr.responseText);
	                    }
	                }
	            });
	        });
	    });
	</script>
<jsp:include page="layout/footer.jsp"/>