// Final Project
// Taina Saenz
// December 5, 2025


import Foundation

struct Book: Identifiable {
    let id: Int
    let title: String
    let author: String
    let coverImageName: String
    let iconName: String
    let rating: Double
    let genres: [String]
    let summary: String
    let reviews: [String]
}

let allBooks: [Book] = [
    Book(id: 1,
         title: "Little Women",
         author: "Louisa May Alcott",
         coverImageName: "little_women_cover",
         iconName: "pencil",
         rating: 4.2,
         genres: ["Domestic Fiction", "Children's Literature", "Comedy", "Novel"],
         summary: "Little Women is a coming-of-age novel by Louisa May Alcott that follows the lives of four sisters—Meg, Jo, Beth, and Amy—as they navigate adolescence and womanhood during the American Civil War. The story, loosely based on Alcott's own life, explores themes of family, love, ambition, and morality, and it has become a timeless classic that celebrates sisterhood and personal growth.",
         reviews: ["I decided to re-read Little Women after watching the new film and am so glad that I did! I enjoyed this book when I first read it at 12, but truly LOVED it this time. The growth and progression of the sisters is wonderful, and the moral lessons infused in Alcott's writing make it a must-read children's classic.",
        "Even though this book was written about the lives of four girls living in the early 1800s, I relate to, and see myself in, each one of the March sisters. I resonate with Jo’s desire to do more with her life than what is expected, with Amy’s passion for art, with Beth’s love for her family, and with Meg’s happiness in being a mother and wife. That is why this book has stood the test of time and why so many readers, including myself, love it so much."]
        ),
    Book(id: 2,
         title: "Pride and Prejudice",
         author: "Jane Austen",
         coverImageName: "pride_and_prejudice_cover",
         iconName: "heart",
         rating: 4.3,
         genres: ["Fiction", "Romance Novel", "Satire", "Regency Romance", "Novel of Manners"],
         summary: "Pride and Prejudice is a novel by Jane Austen about the tumultuous relationship between the witty Elizabeth Bennet and the wealthy, proud Mr. Darcy, who must both overcome their initial biases to fall in love. The story, set in Georgian England, follows the Bennet family, particularly the five daughters, as they navigate social class, marriage, and morality. As Darcy's pride and Elizabeth's prejudice are challenged, they come to recognize the true worth of each other's character, leading to a classic romantic comedy.",
         reviews: ["The storytelling, the descriptions, the humour, the characters, the romance, everything had me so engrossed in the story. it was natural, they all felt so real, this was absolutely perfect. I literally cried when i read the last page out of pure love for this.",
        "I admit I felt more or less the same way this time. I know easily this is a 5 star book for many. It's written beautifully and with such wit. I opted for the audio this time and it was narrated nicely by Rosamund Pike. It was entertaining. This has turned into such a classic romance story. Boy (Mr. Darcy) and Girl (Elizabeth Bennett) meet but dislike each other at first glance. It's the regency period and girls are looking for rich husbands to provide for them but Elizabeth also wants love. It's a magnificent story that seems to be copied in many a romance book and still stands as THE most romantic story of all time. I'm not sure I'd personally give it that merit though but it's still a lovely tale."]
         ),
    Book(id: 3,
         title: "The Outsiders",
         author: "S.E. Hinton",
         coverImageName: "the_outsiders_cover",
         iconName: "person.3",
         rating: 4.5,
         genres: ["Novel", "Young Adult Literature", "Drama", "Bildungsroman"],
         summary: "The Outsiders is a novel by S.E. Hinton about 14-year-old Ponyboy Curtis, a 'greaser' from a working-class family in 1960s Oklahoma. The story centers on the conflict between the greasers and the rival 'Socs,' wealthy teens from the other side of town. After a violent encounter leaves a Soc dead and Ponyboy and his friend Johnny on the run, the two are forced to hide, leading to a heroic act that changes their lives forever and ultimately teaches Ponyboy about empathy and shared humanity across social divides.",
         reviews: ["The Outsiders is gritty, honest and authentic, and a novel that I feel every teenager needs to read",
        "Occasionally a book is written at the perfect time, with the perfect story, with the perfect group of characters; and it is written with a passion and an insight that make it unique, that distinguishes it from any other book and any other story. And sometimes it defines a generation, or a culture or sub-culture of that generation. That, my friends, is what this book does. Is that what 15 year old Susan Eloise Hinton had in mind when she started to write this book? Probably not, but she was affected by what she saw in her 1965 Oklahoma high school; the presence of two rival gangs, the Greasers and the Socs. It inspired her to write a story, their story, and by doing so it resonated across a nation, across a generation, and it became what it is today, a symbol of that generation, and a classic in American literature."]
         ),
    Book(id: 4,
         title: "The Great Gatsby",
         author: "F. Scott Fitzgerald",
         coverImageName: "the_great_gatsby_cover",
         iconName: "fireworks",
         rating: 3.9,
         genres: ["Novel", "Literary Fiction", "Tragedy"],
         summary: "The Great Gatsby is a 1925 novel by F. Scott Fitzgerald about the mysterious millionaire Jay Gatsby and his obsessive love for the married Daisy Buchanan, told through the eyes of their neighbor Nick Carraway. Set in the Jazz Age on Long Island, the story explores themes of wealth, class, love, and the corruption of the American Dream through Gatsby's extravagant parties and tragic pursuit of his past love. The narrative culminates in a series of tragic events that reveal Gatsby's criminal activities and lead to his death, leaving Nick disillusioned with the moral decay he has witnessed.",
         reviews: ["Fitzgerald can set a scene so perfectly, flawlessly. He paints a world of magic and introduces one of the greatest characters of all time, Jay Gatsby. Gatsby is the embodiment of hope, and no one can dissuade him from his dreams. Have you ever had a dream that carried you to heights you could never have dreamed otherwise? When Gatsby is reunited with Daisy Buchanan, he fills the space to the brim with flowers, creating a living dream. How is anyone supposed to compete with that?",
        "The Great Gatsby is in many ways similar to Romeo and Juliet yet it is so much more than a love story"]
         ),
    Book(id: 5,
         title: "Animal Farm",
         author: "George Orwell",
         coverImageName: "animal_farm_cover",
         iconName: "bird",
         rating: 4,
         genres: ["Allegory", "Satire", "Fable", "Novella", "Political Satire", "Roman à clef", "Dystopian Fiction", "Political Fiction"],
         summary: "Animal Farm is an allegorical novella by George Orwell about farm animals who overthrow their human farmer, only to find that the pigs, who lead the new society, become as corrupt and oppressive as their human predecessors. The story chronicles the animals' initial revolutionary ideals of equality and freedom, which are gradually corrupted by the pigs, who rewrite the rules, hoard resources, and exploit the other animals for their own gain. It culminates in the pigs becoming indistinguishable from the humans they originally rebelled against, ending with the final rule that 'all animals are equal, but some animals are more equal than others'.",
         reviews: ["I am amazed at how Orwell criticizes the political maneuvers and totalitarian rule, using animals to explain what humans do. The author beautifully portrays the way a revolution is started to stop what is happening and going full circle comes to the same point it started from. Just the face of power is changed. This book tells how the ruling class makes fool of the working class, uses their energies and resources for their own pleasure. What happens behind the closed doors of power.",
        "So I just got back to reading, and with more mindfullness in what I read. I picked up Animal Farm as it was a short read and I heard alot (like alot) of things from it. My first impression is, the book is a subtle as a brick thrown at you. I'm surprised how very on the nose the allegory is, mind you I'm not the that well-versed in political topics. But I think even without the knowledge of what it tried to coment on, the book by itself is pretty horrifying. The constant gaslighting and deception thay the animal was thrown seemed hopeless. You just know they're in an even worse spot than they were before but because they don't know any better, they keep on following orders from the pig as Jones became a boogeyman to scare the animal to work. The last chapter was especially dreadful as the influence of the pig was stronger than ever, and any sense of independency was distorted into pride in labour working."]
         )

]
