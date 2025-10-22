<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="layout/header.jsp" />

<main class="flex-1 px-2 md:px-10 py-8">
                <div class="mx-auto md:max-w-7xl">
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                        <div class="md:col-span-2">
                            <div class="bg-white p-6 rounded-lg shadow-sm mb-6">									
								<div id="project-description"></div>
                            </div>
                            <div class="bg-white p-6 rounded-lg shadow-sm">
                                <div class="flex justify-between items-center mb-4">
                                    <h2 class="text-gray-900 text-xl font-semibold leading-tight tracking-[-0.015em]">
                                        Tasks</h2>
										<button id="new-task-btn" class="flex items-center gap-2 text-sm font-medium text-white bg-[#141414] hover:bg-opacity-90 cursor-pointer px-4 py-2 rounded-md transition-colors">
											<svg fill="currentColor" height="16" viewBox="0 0 256 256" width="16" xmlns="http://www.w3.org/2000/svg">
											    <path d="M224,128a8,8,0,0,1-8,8H136v80a8,8,0,0,1-16,0V136H40a8,8,0,0,1,0-16h80V40a8,8,0,0,1,16,0v80h80A8,8,0,0,1,224,128Z"></path>
											</svg>
										    New Task
										</button>
                                </div>
								<!-- tasks here -->
                                <div class="overflow-x-auto">
                                    <table class="w-full text-sm">
                                        <thead>
                                            <tr class="text-left text-gray-500 font-medium">
                                                <th class="p-3">Task</th>
                                                <th class="p-3">Priority</th>
												<th class="p-3">Status</th>
                                                <th class="p-3">Assigned To</th>
                                                <th class="p-3">Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="tasks-container">
                                           
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                        <div class="md:col-span-1">
                            <div class="bg-white p-6 rounded-lg shadow-sm">
                                <h2 class="text-gray-900 text-xl font-semibold leading-tight tracking-[-0.015em] mb-4">
                                    Team
								</h2>

								<div class="relative mb-4">
									<p class="mb-2 text-gray-600 text-sm">Add Users in this project</p>
								    <input type="text" id="searchInput" 
								           class="w-full px-3 py-2.5 rounded-lg border border-gray-300 bg-white text-gray-900 placeholder-gray-500 
								                  focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent
								                  transition-all duration-200 ease-in-out
								                  hover:border-gray-400 shadow-sm"
								           placeholder="Search for users..." />
								</div>
								<div class="space-y-4">
								    <div id="users-container" class="user-grid"></div>
								    <div id="searchResults" class="hidden"></div> <!-- Contenedor oculto para resultados de búsqueda -->
								</div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>


	<!-- Modal para Tareas -->
	<div class="fixed inset-0 bg-black/50 z-50 hidden" id="task-modal">
	    <div class="bg-white rounded-lg shadow-lg w-full max-w-lg mx-0 md:mx-4 absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
	        <div class="p-6">
	            <div class="flex justify-between items-center mb-6">
	                <h2 class="text-2xl font-bold text-gray-800" id="modal-title">New Task</h2>
	                <button class="text-gray-400 hover:text-gray-600 close-btn cursor-pointer">
	                    <span class="material-symbols-outlined text-xl">X</span>
	                </button>
	            </div>
	            <form id="taskForm">
	                <input type="hidden" id="taskId" name="taskId" value="">
	                
	                <div class="mb-4">
	                    <label class="block text-sm font-medium text-gray-700 mb-1" for="title">Title</label>
	                    <input type="text" id="title" name="title" maxlength="100" placeholder="Enter the task title" 
	                           class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500" required>
	                </div>

	                <div class="mb-4">
	                    <label class="block text-sm font-medium text-gray-700 mb-1" for="description">Description</label>
	                    <textarea id="description" name="description" placeholder="Enter task description" rows="3"
	                              class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500" required></textarea>
	                </div>

	                <div class="mb-4">
	                    <label class="block text-sm font-medium text-gray-700 mb-1" for="due_date">Due Date</label>
	                    <input type="date" id="due_date" name="due_date" 
	                           class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500" required>
	                </div>

	                <div class="mb-4">
	                    <label class="block text-sm font-medium text-gray-700 mb-1" for="priority">Priority</label>
	                    <select id="priority" name="priority" 
	                            class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500" required>
	                        <option value="High">High</option>
	                        <option value="Medium">Medium</option>
	                        <option value="Low">Low</option>
	                    </select>
	                </div>

	                <div class="mb-6">
	                    <label class="block text-sm font-medium text-gray-700 mb-1" for="user_assigned_id">User Assigned</label>
	                    <select id="user_assigned_id" name="user_assigned_id" 
	                            class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500" required>
	                    </select>
	                </div>

	                <div class="flex justify-end gap-4">
	                    <button type="button" class="px-6 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 hover:bg-gray-50 close-btn cursor-pointer">Cancel</button>
	                    <button type="button" id="createTask" class="px-6 py-2 bg-gray-900 text-white rounded-md text-sm font-medium hover:bg-gray-800 cursor-pointer">Submit</button>
	                </div>
	            </form>
	        </div>
	    </div>
	</div>

<script>
		$(document).ready(function() {
			
        	const email = getCookie('email');
            const userId = getCookie('userId');
            let tasks;
			
			var projectId = "${projectId}"
			var url = "${pageContext.request.contextPath}/tasks?projectId=" + encodeURIComponent(projectId);
			$.ajax({
			    url: url,  
			    type: 'GET',      
			    dataType: 'json', 
			    success: function(response) {
			    	console.log(response);
			    	const project = response.project;
			    	const autor = response.autor;
					tasks = response.tasks;
			        const users = response.users;
			        
					// Control de visibilidad para el autor vs otros usuarios
					if (parseInt(userId) === project.userId) {
					    // Solo mostrar botón "New Task" y campo de búsqueda para el autor
					    $('#new-task-btn').show();
					    $('#searchInput').closest('.relative').show();
					} else {
					    // Ocultar botón "New Task" y campo de búsqueda para no-autores
					    $('#new-task-btn').hide();
					    $('#searchInput').closest('.relative').hide();
					}

			            
					const projectHTML =
					    '<div class="">' +
					        '<h3 class="text-2xl font-bold text-gray-900 mb-4">' + project.title + '</h3>' +
					        '<div class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">' +
					            '<div class="flex flex-col">' +
					                '<span class="text-gray-500 font-medium mb-1">Autor</span>' +
					                '<span class="text-gray-800">' + autor + '</span>' +
					            '</div>' +
					            '<div class="flex flex-col">' +
					                '<span class="text-gray-500 font-medium mb-1">Status</span>' +
					                '<span class="' + (project.status ? 'text-green-600 bg-green-100' : 'text-yellow-600 bg-yellow-100') + 
					                    ' px-2 py-1 rounded-full text-xs font-medium inline-block">' +
					                    (project.status ? 'Completed' : 'In Progress') +
					                '</span>' +
					            '</div>' +
					            '<div class="flex flex-col">' +
					                '<span class="text-gray-500 font-medium mb-1">Start Date</span>' +
					                '<span class="text-gray-800">' + project.startDate + '</span>' +
					            '</div>' +
					            '<div class="flex flex-col">' +
					                '<span class="text-gray-500 font-medium mb-1">End Date</span>' +
					                '<span class="text-gray-800">' + project.endDate + '</span>' +
					            '</div>' +
					            '<div class="md:col-span-2 flex flex-col">' +
					                '<span class="text-gray-500 font-medium mb-1">Description</span>' +
					                '<p class="text-gray-700 leading-relaxed bg-gray-50 p-3 rounded-lg">' + project.description + '</p>' +
					            '</div>' +
					        '</div>' +
					        '<input type="hidden" value="' + project.userId + '" id="project-userId" />' +
					    '</div>';

					$('#project-description').html(projectHTML);
			            
				    	let deleteButtonHTML = '';
				        if (parseInt(userId) === project.userId) {
				            deleteButtonHTML = '<button class="btn-delete">Eliminar</button>';
				        }
			            
						// tasks here
						// Renderizar tareas en formato de tabla
						const tasksContainer = $("#tasks-container");
						tasksContainer.empty();

						// Convertir userId a número para comparaciones
						const currentUserId = parseInt(userId);

						tasks.forEach(task => {
						    let priorityClass = "";
						    let priorityText = "";
						    
						    if (task.priority === "High") {
						        priorityClass = "bg-red-100 text-red-800";
						        priorityText = "High";
						    } else if (task.priority === "Medium") {
						        priorityClass = "bg-yellow-100 text-yellow-800";
						        priorityText = "Medium";
						    } else {
						        priorityClass = "bg-green-100 text-green-800";
						        priorityText = "Low";
						    }
						    
						    // Determinar clase y texto para el estado
						    let statusClass = task.status ? "bg-green-100 text-green-800" : "bg-gray-100 text-gray-800";
						    let statusText = task.status ? "Completed" : "Incompleted";
						    
						    let assignedUser = users.find(user => user.id === task.userAsignedId);
						    let assignedUserName = assignedUser ? assignedUser.name : "No assigned";
						    
						    let completeButtonHTML = '';
						    let editButtonHTML = '';
						    let deleteButtonHTML = '';
						    
						    // Verificar si el usuario actual es el asignado a la tarea Y la tarea no está completada
						    if (currentUserId === task.userAsignedId && !task.status) {
						        completeButtonHTML = '<button class="btn-complete text-blue-600 hover:text-blue-800 text-sm font-medium px-2 py-1 rounded bg-blue-50 cursor-pointer" data-task-id="' + task.id + '">Mark Complete</button>';
						    }
						    
						    // Verificar si el usuario actual es el autor del proyecto (independientemente de si está asignado o no)
						    if (currentUserId === project.userId) {
						        editButtonHTML = '<button class="btn-edit text-blue-600 hover:text-blue-800 p-1.5 rounded-md transition-colors px-2 py-1 bg-blue-50 cursor-pointer" data-task-id="' + task.id + '"><span class="material-symbols-outlined text-xs"><i class="fa-solid fa-pencil"></i></span></button>';
						        deleteButtonHTML = '<button class="btn-delete text-red-600 hover:text-red-800 p-1.5 rounded-md transition-colors px-2 py-1 bg-red-50 cursor-pointer" data-task-id="' + task.id + '"><span class="material-symbols-outlined text-xs"><i class="fa-solid fa-trash"></i></span></button>';
						    }
						    
						    let rowStatusClass = task.status ? "text-gray-400" : "";
						    
						    let taskCardHTML = 
						        '<tr class="border-t border-gray-200 ' + rowStatusClass + '" id="task-' + task.id + '">' +
						            '<td class="p-3">' +
						                '<p class="font-medium text-gray-800">' + task.title + '</p>' +
						                '<p class="text-gray-500 text-xs">' + task.description + '</p>' +
						            '</td>' +
						            '<td class="p-3">' +
						                '<span class="px-2 py-1 text-xs font-medium rounded-full ' + priorityClass + '">' + priorityText + '</span>' +
						            '</td>' +
						            '<td class="p-3">' +  // Nueva celda para el estado
						                '<span class="px-2 py-1 text-xs font-medium rounded-full ' + statusClass + '">' + statusText + '</span>' +
						            '</td>' +
						            '<td class="p-3 text-gray-700">' + assignedUserName + '</td>' +
						            '<td class="p-3 text-right">' +
						                '<div class="flex justify-start gap-2 items-center">' +
						                    completeButtonHTML +
						                    editButtonHTML +
						                    deleteButtonHTML +
						                '</div>' +
						            '</td>' +
						        '</tr>';

						    tasksContainer.append(taskCardHTML);
						});
			        
		                const userSelect = $("#user_assigned_id");
		                users.forEach(user => {
		                    let userOption = '<option value="' + user.id + '">' + user.name + '</option>';
		                    userSelect.append(userOption);
		                });
		                
						const usersContainer = $("#users-container");
						usersContainer.empty();

						users.forEach(user => {
						    let removeButtonHTML = '';
						    
						    // Solo el autor del proyecto puede eliminar usuarios
						    if (parseInt(userId) === project.userId) {
						        removeButtonHTML = 
						            '<button class="btn-remove text-red-600 hover:text-red-800 bg-red-50 px-2 py-1 rounded-md cursor-pointer" data-user-id="' + user.id + '">' +
						                '<span class="material-symbols-outlined text-xs">Remove User <i class="fa-solid fa-trash"></i></span>' +
						            '</button>';
						    }
						    
						    let userCardHTML = 
						        '<div class="flex justify-between items-center gap-3">' +
						            '<div>' +
						                '<p class="text-gray-800 text-sm font-semibold">' + user.name + '</p>' +
						                '<p class="text-gray-500 text-xs">' + user.email + '</p>' +
						            '</div>' +
						            removeButtonHTML +
						        '</div>';

						    usersContainer.append(userCardHTML);
						});
			     
			    },
			    error: function(xhr, status, error) {
			    	console.log(status);
			        console.error("Error al obtener el proyecto:", error);
			    }
			});
			
			// complete a task
			$('#tasks-container').on('click', '.btn-complete', function(event) {
				const taskId = $(this).data('task-id');
				console.log("Marcar como completa la tarea con ID:", taskId);
		            
				if (!confirm("�Est�s seguro de que deseas completar esta tarea?")) {
		        	return;
		        }
				
				$.ajax({
					url: '${pageContext.request.contextPath}/tasks-actions',       
					type: 'PUT',           
					contentType: 'application/json', 
					dataType: 'json',       
					data: JSON.stringify({  
						taskId: taskId,
	        	       	userId: parseInt(userId)
	        	    }),
					success: function(response) {
						alert("Task terminada.");
		                location.reload();
					},
					error: function(xhr, status, error) {
		            	alert("Hubo un error al intentar eliminar la tarea. Int�ntalo de nuevo.");
		                console.error("Error en la eliminaci�n:", error);
		            }
		        });
		    });
			 
			// delete a task
		    $('#tasks-container').on('click', '.btn-delete', function(event) {
		    	const taskId = $(this).data('task-id');
		        console.log("Eliminar tarea con ID:", taskId);
		            
		   	    if (!confirm("�Est�s seguro de que deseas eliminar esta tarea?")) {
		        	return;
		        }
		            
				$.ajax({
		        	url: '${pageContext.request.contextPath}/tasks',       
	        	    type: 'DELETE',           
	        	    contentType: 'application/json', 
	        	    dataType: 'json',       
	        	    data: JSON.stringify({  
	        	    	projectId: projectId,
	        	       	userProjectId: userId,
	        	       	taskToUpdateId: taskId
	        	    }),
		            success: function(response) {
		            	alert("Tarea eliminada correctamente.");
		                $('#task-' + taskId).remove();		                    
					},
					error: function(xhr, status, error) {
		            	alert("Hubo un error al intentar eliminar la tarea. Int�ntalo de nuevo.");
		                console.error("Error en la eliminaci�n:", error);
		            }
		        });
		     });
			
		    // update task    
			$('#tasks-container').on('click', '.btn-edit', function(event) {
			    event.preventDefault();
			    const taskId = $(this).data('task-id');
			    console.log("Editando la tarea con ID:", taskId);
			    
			    const task = tasks.find(t => t.id === taskId);
			    if (task) {
			        $('#taskId').val(task.id);
			        $('#title').val(task.title);
			        $('#description').val(task.description);
			        $('#due_date').val(task.dueDate);
			        $('#priority').val(task.priority);
			        $('#user_assigned_id').val(task.userAsignedId);
			        $('#modal-title').text('Edit Task');
			        $('#task-modal').removeClass('hidden'); // ← USA EL NUEVO MODAL
			    } else {
			        console.error("Tarea no encontrada.");
			    }
			});

			// create or update
			$('#createTask').click(function(event){
				event.preventDefault();
		     
				var taskId = $('#taskId').val();  
				console.log("taskId recuperado ->", taskId);
				var title = $('#title').val();
				var description = $('#description').val();
				var dueDate = $('#due_date').val();
				var priority = $('#priority').val();
				var userAsigned = $('#user_assigned_id').val();
				var userProjectId = $('#project-userId').val();
				
				let data = {};
		        data.title = title;
				data.description = description;
				data.dueDate = dueDate;
				data.priority = priority;
				data.userAsignedId = parseInt(userAsigned);
				data.projectId = parseInt(projectId);  
				data.userProjectId = parseInt(userProjectId);
				
				var method = taskId ? 'PUT' : 'POST';  
					
				if (taskId) {
					console.log("Entra a editar, m�todo:", method);
					data.taskToUpdateId = parseInt(taskId);  
					console.log("Datos para editar:", data);
				} else {
					console.log("Entra a nuevo, m�todo:", method);
					console.log("Datos para crear:", data);
		        }

				$.ajax({
					url: '${pageContext.request.contextPath}/tasks',  
					type: method,  
					contentType: 'application/json',
					dataType: 'json',
					data: JSON.stringify(data),
					success: function(response) {
						console.log("Tarea creada/actualizada con �xito:", response);
						setTimeout(function() {
							window.scrollTo(0, 0);
						}, 100);
						location.reload();
					},
					error: function(xhr, status, error) {
			            console.error("Error al crear/actualizar la tarea:", error);
						var errors = JSON.parse(xhr.responseText);
						console.error("Errores recibidos:", errors);
						$('.error-message').remove();  
						for (var field in errors) {
							var errorMessage = errors[field];
							var inputId = field;
							if (field === "dueDate") inputId = "due_date";
							if (field === "endDate") inputId = "end_date";
							$('#' + inputId).after('<span class="error-message" style="color: red;">' + errorMessage + '</span>');
			            }
			        }
		      	});
		    });

            // serach users to asigned to project
			$('#searchInput').on('input', function() {
			    const keyword = $(this).val().trim();
			    
			    if (keyword === "") {
			        // Si está vacío, mostrar usuarios del proyecto y ocultar resultados de búsqueda
			        $('#searchResults').addClass('hidden');
			        $('#users-container').removeClass('hidden');
			        return;
			    }
			    
			    $.ajax({
			        url: '${pageContext.request.contextPath}/search-user',
			        type: 'POST',
			        contentType: 'application/json',
			        dataType: 'json',
			        data: JSON.stringify({ 
			            keyword: keyword,
			            userId: parseInt(userId),
			            projectId: parseInt(projectId)
			        }),
			        success: function(response) {
			            console.log("Respuesta JSON del servidor:", response);
			            
			            // Ocultar usuarios del proyecto y mostrar resultados de búsqueda
			            $('#users-container').addClass('hidden');
			            $('#searchResults').removeClass('hidden').html("");
			            
			            if (response.message) {
			                $('#searchResults').html("<p class='text-gray-600 p-4'>" + response.message + "</p>");
			            } else {
			                const users = response;
			                users.forEach(user => {
			                    let userCardHTML = 
			                        '<div class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg">' +
			                            '<div class="flex-1">' +
			                                '<p class="text-gray-800 text-sm font-semibold">' + user.name + '</p>' +
			                                '<p class="text-gray-500 text-xs">' + user.email + '</p>' +
			                            '</div>' +
			                            '<button class="btn-add flex items-center justify-between bg-[#141414] cursor-pointer text-white px-3 py-1 rounded-md text-xs hover:bg-opacity-10" data-user-id="' + user.id + '">' +
											'<svg fill="currentColor" height="16" viewBox="0 0 256 256" width="16" xmlns="http://www.w3.org/2000/svg">' +
											    '<path d="M224,128a8,8,0,0,1-8,8H136v80a8,8,0,0,1-16,0V136H40a8,8,0,0,1,0-16h80V40a8,8,0,0,1,16,0v80h80A8,8,0,0,1,224,128Z"></path>' +
											'</svg>' +
			                                '<span> Add User</span>' +
			                            '</button>' +
			                        '</div>';
			                    $('#searchResults').append(userCardHTML);
			                });
			            }
			        },
			        error: function(xhr, status, error) {
			            console.log("Error al realizar la búsqueda:", error, status);
			            $('#searchResults').html("<p class='text-red-500 p-4'>Error al realizar la búsqueda.</p>");
			        }
			    });
			});

			// También agrega esto para limpiar la búsqueda cuando se agregue un usuario
			$(document).on('click', '.btn-add', function() {
			    $('#searchInput').val(''); // Limpiar el campo de búsqueda
			    $('#searchResults').addClass('hidden').html(""); // Ocultar y limpiar resultados
			    $('#users-container').removeClass('hidden'); // Mostrar usuarios del proyecto again
			});
            
            // add user to project
			$(document).on('click', '.btn-add', function() {
			    const userIdToAdd = $(this).data('user-id'); 
			    console.log('Agregar al proyecto el usuario con id:', userIdToAdd);
			    
			    // Limpiar la búsqueda
			    $('#searchInput').val('');
			    $('#searchResults').addClass('hidden').html("");
			    $('#users-container').removeClass('hidden');

			    $.ajax({
			        url: '${pageContext.request.contextPath}/tasks-actions', 
			        type: 'POST', 
			        contentType: 'application/json', 
			        data: JSON.stringify({
			            userId: userIdToAdd,
			            projectId: parseInt(projectId)
			        }), 
			        success: function(response) {
			            console.log('Usuario agregado al proyecto:', response);
			            alert("Usuario agregado correctamente.");
			            location.reload(); // Recargar para mostrar el usuario en la lista del equipo
			        },
			        error: function(xhr, status, error) {
			            console.error('Error al agregar usuario:', error);
			            alert('Hubo un error al asignar el usuario al proyecto');
			        }
			    });
			});
            
            // remove user form project
            $(document).on('click', '.btn-remove', function() {
                const userId = $(this).data('user-id'); 
                console.log('remove al proyecto el usuario con id:', userId);
				
				if (!confirm("�Est�s seguro de que deseas quitar este usuario?")) {
					return;
		        }

                $.ajax({
                    url: '${pageContext.request.contextPath}/tasks-actions', 
                    type: 'DELETE', 
                    contentType: 'application/json', 
                    data: JSON.stringify({
                    	userId: userId,
                    	projectId: parseInt(projectId)
                    }), 
                    success: function(response) {
                        console.log('Usuario agregado al proyecto:', response);
                        alert("Usuario removido correctamente.");
                        location.reload();
                        $('#message').text('Usuario asignado al proyecto exitosamente').addClass('success').removeClass('error');
                    },
                    error: function(xhr, status, error) {
                        console.error('Error al agregar usuario:', error);
                        $('#message').text('Hubo un error al asignar el usuario al proyecto').addClass('error').removeClass('success');
                    }
                });
                
            });
            
		    // modal
			// Abrir modal para nueva tarea
			// Abrir modal para nueva tarea
			$('#new-task-btn').on('click', function() {
			    $('#taskId, #title, #description, #due_date, #user_assigned_id').val('');
			    $('#priority').val('High');
			    $('.error-message').remove();
			    $('#modal-title').text('New Task');
			    $('#task-modal').fadeIn(); // Misma lógica que proyectos
			});

			// Cerrar modal - Misma lógica que proyectos
			$('#task-modal .close-btn').on('click', function() { 
			    $('#task-modal').fadeOut(); 
			});

			// Cerrar modal al hacer clic fuera - Misma lógica que proyectos
			$('#task-modal').on('click', function(e) { 
			    if (e.target === this) {
			        $(this).fadeOut(); 
			    }
			});

			// Editar tarea - Actualizada con la misma lógica
			$('#tasks-container').on('click', '.btn-edit', function(event) {
			    event.preventDefault();
			    const taskId = $(this).data('task-id');
			    console.log("Editando la tarea con ID:", taskId);
			    
			    const task = tasks.find(t => t.id === taskId);
			    if (task) {
			        $('#taskId').val(task.id);
			        $('#title').val(task.title);
			        $('#description').val(task.description);
			        $('#due_date').val(task.dueDate);
			        $('#priority').val(task.priority);
			        $('#user_assigned_id').val(task.userAsignedId);
			        $('#modal-title').text('Edit Task');
			        $('#task-modal').fadeIn(); // Misma lógica que proyectos
			    } else {
			        console.error("Tarea no encontrada.");
			    }
			});
		});
	</script>


<jsp:include page="layout/footer.jsp" />