

// controllers finds an error, and throw it with status and code
// this errorhandler catches it and sends the json 


function notFound(req,res,next){
    const error = new Error("Route not found");
    error.status = 404;
    error.code = 'NOT_FOUND';
    next(error);
}



function errorHandler(err, req, res, next){

    console.error(err);

    if (err.status) {
        return res.status(err.status).json({
            error: {
                code: err.code || 'BAD_REQUEST',
                message: err.message,
            },
        });
    }

    res.status(500).json({
        error: {
            code: 'INTERNAL_ERROR',
            message: 'Something went wrong. Please try again.',
        },
    });

}

module.exports ={
    notFound,
    errorHandler
};




