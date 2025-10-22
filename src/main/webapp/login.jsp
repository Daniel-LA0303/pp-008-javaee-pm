<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="layout/header.jsp"/>

	<div class="relative min-h-[calc(100vh-64px)] flex items-center justify-center bg-gray-50 p-4 sm:p-6 lg:p-8">
	  <div class="absolute inset-0 bg-gradient-to-br from-white via-white/80 to-transparent"></div>
	
	  <div class="relative w-full max-w-md bg-white p-8 sm:p-10 lg:p-12 rounded-2xl shadow-2xl transition-all duration-300 ease-in-out hover:shadow-lg">
	    
	
	    <div class="text-center mb-8">
	      <h1 class="text-3xl sm:text-4xl font-bold text-gray-900 tracking-tight">Welcome Back</h1>
	      <p class="mt-2 text-sm sm:text-base text-gray-600">Log in to manage your projects.</p>
	    </div>
	
	
	    <form action="#" class="space-y-6" method="POST">
	      
	
	      <div>
	        <label class="block text-sm font-medium text-gray-900" for="email">Email address</label>
	        <div class="mt-1">
	          <input autocomplete="email" id="email" name="email" type="email" required
	            placeholder="you@example.com"
	            class="appearance-none block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm 
	                   placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-indigo-500 
	                   focus:border-transparent sm:text-sm transition duration-200"/>
	        </div>
	      </div>
	
	      <div>
	        <label class="block text-sm font-medium text-gray-900" for="password">Password</label>
	        <div class="mt-1">
	          <input autocomplete="current-password" id="password" name="password" type="password" required
	            placeholder="••••••••"
	            class="appearance-none block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm 
	                   placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-indigo-500 
	                   focus:border-transparent sm:text-sm transition duration-200"/>
	        </div>
	      </div>
	
	      <div>
	        <button
				id="submitLogin" 
				type="submit"
	          	class="w-full flex justify-center py-3 px-4 border border-transparent rounded-lg shadow-sm 
	                 text-sm font-medium text-white bg-indigo-600 hover:bg-indigo-700 
	                 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 
	                 transition-transform duration-200 transform hover:scale-105">
	          Log in
	        </button>
	      </div>
	    </form>
	

	    <p class="mt-8 text-center text-sm text-gray-600">
	      Don't have an account?
	      <a href="${pageContext.request.contextPath}/register" 
	         class="font-medium text-indigo-600 hover:text-indigo-700 transition duration-200">
	        Sign up
	      </a>
	    </p>
	  </div>
	</div>

    
    <script type="text/javascript">
	    $(document).ready(function () {
	        $("#submitLogin").click(function (event) {
	            event.preventDefault();
	
	            var password = $("#password").val();
	            var email = $("#email").val();
	
	            $(".text-danger").remove();
				
	            $.ajax({
	                url: "/app-pm/login",
	                type: "POST",
	                contentType: "application/x-www-form-urlencoded",
	                data: {
	                    password: password,
	                    email: email
	                },
	                success: function (response) {
	                    console.log("login exitoso:", response);
	                    window.location.href = "/app-pm/principal.html"; 
	                },
	                error: function (xhr) {
	                    if (xhr.status === 400) { 
	                    	console.log(xhr.status);
	                    	console.log(errors);
	                        var errors = JSON.parse(xhr.responseText);
	                        
	                        if (errors.email) {
	                            $("#email").after('<p class="text-danger">' + errors.email + '</p>');
	                        }
	                        if (errors.password) {
	                            $("#password").after('<p class="text-danger">' + errors.password + '</p>');
	                        }
	                    }else if (xhr.status === 404) {                       
	                        $(".text-danger").remove();
	
	                        $("#email").after('<p class="text-danger">This email do not exists</p>');
	                    } else if(xhr.status === 401){
	                    	$(".text-danger").remove();
	
	                        $("#password").after('<p class="text-danger">Incorrect password</p>');
	                    }else{
	                        console.error("Error en el registro:", xhr.responseText);
	                    }
	                }
	            });
	            
	        });
	    });
	</script>
<jsp:include page="layout/footer.jsp"/>