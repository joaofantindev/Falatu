class ProdutosController < ApplicationController
    before_action :set_produto, only: [:show, :edit, :update, :destroy]

    def index
        @produtos = Produto.all
    end
    def show
    end

    def new
        @produto = Produto.new
    end

    def create
        @produto = Produto.new(produto_params)

        if @produto.save
            redirect_to @produto, notice: "criado com sucesso."
        else
            render :new, status: :unprocessable_entity
        end

        # se der true, ok, se nn retorna para a tela de new com os erros
    end

    def edit
    end

    def update
        if @produto.update(produto_params)
            redirect_to @produto, notice: "atualizado com sucesso."
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @produto.destroy
        redirect_to produtos_url, notice: "deletado com sucesso."
    end

    private # daqui pra baixo são metodos privados, só podem ser chamados dentro da classe

    def set_produto
        @produto = Produto.find(params[:id])
    end

    def produto_params
        params.require(:produto).permit(:nome, :preco, :category_id)
    end
    
end
