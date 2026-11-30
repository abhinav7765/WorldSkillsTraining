using System;
using System.Collections.Generic;
using System.Text;

namespace PostsApp
{
    public class Post
    {

        public int id { get; set; }
        public string title { get; set; }
        public string body { get; set; }
        public List<string> tags { get; set; }

        public Reactions reactions { get; set; }


        public int views { get; set; }
        public int userId { get; set; }
    }

    public class Reactions
    {
        public int likes { get; set; }
        public int dislikes { get; set; }
    }
    public class Posts
    {
       public List<Post> posts { get; set; }
    }
}