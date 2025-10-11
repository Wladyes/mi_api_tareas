require "test_helper"

class TareasControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tarea = tareas(:one)
  end

  test "should get index" do
    get tareas_url, as: :json
    assert_response :success
  end

  test "should create tarea" do
    assert_difference("Tarea.count") do
      post tareas_url, params: { tarea: { completada: @tarea.completada, titulo: @tarea.titulo } }, as: :json
    end

    assert_response :created
  end

  test "should show tarea" do
    get tarea_url(@tarea), as: :json
    assert_response :success
  end

  test "should update tarea" do
    patch tarea_url(@tarea), params: { tarea: { completada: @tarea.completada, titulo: @tarea.titulo } }, as: :json
    assert_response :success
  end

  test "should destroy tarea" do
    assert_difference("Tarea.count", -1) do
      delete tarea_url(@tarea), as: :json
    end

    assert_response :no_content
  end
end
