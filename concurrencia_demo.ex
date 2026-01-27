defmodule ConcurrencyDemo do
  # Processo que simula trabalho pesado
  def heavy_work(pid) do
    receive do
      {:start, data} ->
        IO.puts("Processo #{inspect(self())} iniciando trabalho com: #{inspect(data)}")
        :timer.sleep(2000)
        IO.puts("Processo #{inspect(self())} finalizou o trabalho")
        send(pid, {:result, self(), "Trabalho concluído"})
        heavy_work(pid)
      
      {:stop} ->
        IO.puts("Processo #{inspect(self())} sendo encerrado")
    end
  end

  # Processo gerenciador que coordena outros processos
  def manager() do
    # Cria 5 processos trabalhadores
    workers = for i <- 1..5 do
      spawn(fn -> heavy_work(self()) end)
    end

    IO.puts("#{length(workers)} processos trabalhadores criados")

    # Envia tarefas para cada processo
    Enum.each(Enum.with_index(workers), fn {worker_pid, index} ->
      send(worker_pid, {:start, "Tarefa #{index + 1}"})
    end)

    # Recebe resultados de todos os processos
    receive_results(length(workers))

    # Encerra todos os processos
    Enum.each(workers, fn worker_pid ->
      send(worker_pid, {:stop})
    end)

    IO.puts("Gerenciamento concluído")
  end

  defp receive_results(0) do
    IO.puts("Todos os resultados recebidos")
  end

  defp receive_results(count) do
    receive do
      {:result, pid, message} ->
        IO.puts("Recebido resultado do processo #{inspect(pid)}: #{message}")
        receive_results(count - 1)
    after
      3000 ->
        IO.puts("Timeout esperando resultados")
        receive_results(count - 1)
    end
  end

  # Processo consumidor-produzidor
  def buffer(size) do
    buffer_loop([], size)
  end

  defp buffer_loop(queue, max_size) do
    receive do
      {:produce, item} ->
        if length(queue) < max_size do
          new_queue = queue ++ [item]
          IO.puts("Produzido: #{inspect(item)}. Queue: #{inspect(new_queue)}")
          buffer_loop(new_queue, max_size)
        else
          IO.puts("Buffer cheio! Item #{inspect(item)} descartado")
          buffer_loop(queue, max_size)
        end
      
      {:consume} ->
        case queue do
          [] ->
            IO.puts("Buffer vazio!")
            send(self(), {:empty})
            buffer_loop(queue, max_size)
          
          [head | tail] ->
            IO.puts("Consumido: #{inspect(head)}. Queue restante: #{inspect(tail)}")
            buffer_loop(tail, max_size)
        end
    end
  end

  # Processo que simula fila de tarefas
  def task_queue() do
    task_queue_loop([])
  end

  defp task_queue_loop(queue) do
    receive do
      {:add_task, task} ->
        new_queue = queue ++ [task]
        IO.puts("Tarefa adicionada: #{inspect(task)}. Fila atual: #{inspect(length(new_queue))} tarefas")
        task_queue_loop(new_queue)
      
      {:process_next} ->
        case queue do
          [] ->
            IO.puts("Nenhuma tarefa na fila")
            task_queue_loop([])
          
          [head | tail] ->
            IO.puts("Processando tarefa: #{inspect(head)}")
            :timer.sleep(1000)
            IO.puts("Tarefa concluída: #{inspect(head)}")
            task_queue_loop(tail)
        end
    end
  end

  # Função principal para demonstrar concorrência
  def run do
    IO.puts("=== Demonstração de Concorrência em Elixir ===\n")

    # Exemplo 1: Gerenciador e processos trabalhadores
    IO.puts("--- Exemplo 1: Gerenciador e Processos Trabalhadores ---")
    spawn(fn -> manager() end)

    # Pequeno atraso para ver a execução
    :timer.sleep(100)

    # Exemplo 2: Buffer circular (Producer-Consumer)
    IO.puts("\n--- Exemplo 2: Buffer Circular (Producer-Consumer) ---")
    buffer_pid = spawn(fn -> buffer(3) end)
    
    send(buffer_pid, {:produce, "Item 1"})
    send(buffer_pid, {:produce, "Item 2"})
    send(buffer_pid, {:produce, "Item 3"})
    send(buffer_pid, {:produce, "Item 4"}) # Buffer cheio
    send(buffer_pid, {:consume})
    send(buffer_pid, {:produce, "Item 5"})

    :timer.sleep(500)

    # Exemplo 3: Fila de tarefas
    IO.puts("\n--- Exemplo 3: Fila de Tarefas ---")
    task_queue_pid = spawn(fn -> task_queue() end)
    
    send(task_queue_pid, {:add_task, "Tarefa A"})
    send(task_queue_pid, {:add_task, "Tarefa B"})
    send(task_queue_pid, {:add_task, "Tarefa C"})
    send(task_queue_pid, {:process_next})
    send(task_queue_pid, {:process_next})
    send(task_queue_pid, {:add_task, "Tarefa D"})
    send(task_queue_pid, {:process_next})

    IO.puts("\n=== Todos os exemplos executados ===")
  end
end

# Executa a demonstração se o módulo for executado diretamente
if Code.ensure_loaded?(ConcurrentTasks) do
  ConcurrentTasks.run()
end