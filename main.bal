// import ballerina/ai;
import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /blogs on httpDefaultListener {
    resource function post review(http:Headers headers, @http:Payload Blog blog) returns error|json|http:InternalServerError {
        do {
            Review review = check model->generate(`You are an expert content reviewer for a blog site that 
    categorizes posts under the following categories: "Gardening", "Sports", "Health", "Technology", "Travel"

    Your tasks are:
    1. Suggest a suitable category for the blog from exactly the specified categories. 
       If there is no match, use null.

    2. Rate the blog post on a scale of 1 to 10 based on the following criteria:
    - **Relevance**: How well the content aligns with the chosen category.
    - **Depth**: The level of detail and insight in the content.
    - **Clarity**: How easy it is to read and understand.
    - **Originality**: Whether the content introduces fresh perspectives or ideas.
    - **Language Quality**: Grammar, spelling, and overall writing quality.

Here is the blog post content:

Title: ${blog.title}
Content: ${blog.content}`);
            return review;
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }
}
