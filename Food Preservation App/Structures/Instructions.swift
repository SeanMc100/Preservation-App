//
//  Instructions.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 12/1/26.
//

import Foundation

let definitions: [String: String] = [
    "Freezing": "A preservation method using temperatures between 0°F or below. ",
    "Pickling": "Packing food into glass jars and heating them to kill bacteria and create an airtight vacuum seal.",
    "Sugaring": "A method that extends shelf life by soaking foods in an acidic vinegar solution or a salty brine."
]

let preservationGuides: [String: (requirements: [String], steps: [String])] = [
        
        // MARK: - Apples
        
        "Apples-Freezing": (
            requirements: ["Apples", "Knife and cutting board", "Vegetable peeler", "Apple corer", "Ascorbic acid", "Mixing bowl", "Baking tray", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Wash, peel and remove the core.", "2. Cut into slices.", "3. Treat with ascorbic acid following the recipe to reduce browning.", "4. Freeze slices on a tray or pack using the recommended dry-pack method.", "5. Seal, label and freeze."]
        ),
        "Apples-Pickling": (
            requirements: ["Apples", "Vinegar of specified acidity", "Sugar", "Cinnamon and specified spices", "Ascorbic acid", "Knife and cutting board", "Cooking pot", "Canning equipment"],
            steps: ["1. Wash, peel, slice and core apples.", "2. Treat slices to prevent browning.", "3. Prepare the specified spiced vinegar and sugar syrup.", "4. Cook apple rings in the syrup.", "5. Pack into prepared jars with ½-inch headspace.", "6. Process according to the tested recipe."]
        ),
        "Apples-Sugaring": (
            requirements: ["Apples", "Sugar", "Water", "Pectin, if required by recipe", "Large cooking pot", "Jelly bag or cheesecloth", "Measuring cups and spoons", "Canning jars, lids and bands", "Jar lifter and funnel", "Boiling-water canner"],
            steps: ["1. Wash and chop tart apples without removing peels or cores.", "2. Add the specified water and simmer for 20–25 minutes.", "3. Strain the fruit to collect juice.", "4. Combine juice, sugar and any selected recipe ingredients.", "5. Cook to the required gel point.", "6. Fill prepared jars with ¼-inch headspace and process as directed."]
        ),
        
        // MARK: - Pears
        
        "Pears-Freezing": (
            requirements: ["Pears", "Sugar and water for syrup", "Ascorbic acid, as directed", "Knife and cutting board", "Vegetable peeler", "Cooking pot", "Measuring cups", "Freezer-safe containers", "Labels and marker"],
            steps: ["1. Wash, peel and core firm pears.", "2. Cut into slices.", "3. Heat in 40% sugar syrup for 1–2 minutes.", "4. Drain, cool and cover with cold 40% syrup in freezer containers.", "5. Leave recommended headspace, seal, label and freeze."]
        ),
        "Pears-Pickling": (
            requirements: ["Pears", "Vinegar of specified acidity", "Sugar", "Cinnamon and cloves, as directed", "Ascorbic acid", "Knife and peeler", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash, peel and prepare suitable pickling pears.", "2. Treat with ascorbic acid to prevent discoloration.", "3. Prepare the specified vinegar, sugar and spice syrup.", "4. Simmer pears in the syrup for 20–25 minutes.", "5. Pack into hot jars with syrup and ½-inch headspace.", "6. Process in a boiling-water canner as directed."]
        ),
        "Pears-Sugaring": (
            requirements: ["Pears", "Sugar", "Lemon", "Water", "Knife and cutting board", "Vegetable peeler", "Large cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash, peel, core and cut pears.", "2. Prepare the specified sugar syrup.", "3. Cook pears with the syrup, remaining sugar and lemon.", "4. Refrigerate the mixture for 12–24 hours as directed.", "5. Reheat and fill prepared jars with ¼-inch headspace.", "6. Process according to the tested recipe."]
        ),
        
        // MARK: - Blueberries
        
        "Blueberries-Freezing": (
            requirements: ["Blueberries", "Sorting bowl", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Select ripe berries and remove stems and damaged fruit.", "2. Leave unwashed for better skin texture when dry freezing.", "3. Spread berries in a single layer on a tray.", "4. Freeze until firm, then transfer to freezer containers.", "5. Seal, label and freeze. Wash before using."]
        ),
        "Blueberries-Sugaring": (
            requirements: ["Blueberries", "Sugar", "Pectin, if required", "Lemon juice, if required", "Potato masher", "Large cooking pot", "Measuring cups and spoons", "Stirring spoon", "Canning equipment"],
            steps: ["1. Wash blueberries and remove stems.", "2. Crush and measure the berries.", "3. Measure sugar, pectin and acid as required by the chosen blueberry jam recipe.", "4. Combine and cook ingredients in the specified order.", "5. Fill prepared jars with the required headspace.", "6. Process and store according to the recipe."]
        ),
        
        // MARK: - Raspberries
        
        "Raspberries-Freezing": (
            requirements: ["Raspberries", "Colander or strainer", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Select ripe, firm raspberries.", "2. Rinse gently and drain.", "3. Arrange in a single layer on a tray.", "4. Freeze until firm and transfer to freezer containers.", "5. Seal, label and freeze."]
        ),
        "Raspberries-Sugaring": (
            requirements: ["Raspberries", "Sugar", "Pectin, if required", "Mixing bowl", "Potato masher or fork", "Measuring cups", "Cooking pot", "Canning equipment or freezer-safe containers, depending on recipe"],
            steps: ["1. Wash, drain and sort raspberries.", "2. Crush and measure the fruit.", "3. Add the specified sugar.", "4. Cook and stir until the mixture reaches the required gel point.", "5. Fill prepared jars, leaving ¼-inch headspace.", "6. Process in a boiling-water canner as directed."]
        ),
        
        // MARK: - Strawberries
        
        "Strawberries-Freezing": (
            requirements: ["Strawberries", "Colander", "Knife or strawberry huller", "Cutting board", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Select ripe, firm strawberries.", "2. Wash, drain and remove green tops.", "3. Leave whole or slice.", "4. Freeze using the recommended unsweetened tray-pack method, then transfer to freezer containers.", "5. Seal, label and freeze."]
        ),
        "Strawberries-Sugaring": (
            requirements: ["Strawberries", "Sugar", "Appropriate pectin", "Water, if required", "Mixing bowl", "Potato masher or fork", "Measuring cups", "Saucepan, if required", "Freezer-safe containers", "Labels and marker"],
            steps: ["1. Wash strawberries and remove green tops.", "3. Crush and measure the fruit.", "4. Mix with the specified sugar.", "5. Prepare powdered pectin according to the tested recipe.", "6. Combine fruit and pectin mixture.", "7. Fill suitable containers and refrigerate or freeze following the recipe's setting instructions."]
        ),
        
        // MARK: - Carrots
        
        "Carrots-Freezing": (
            requirements: ["Carrots", "Vegetable peeler", "Knife and cutting board", "Large cooking pot", "Water", "Ice", "Large mixing bowl", "Colander", "Timer", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Wash, peel and remove the tops.", "2. Slice, dice or leave small carrots whole.", "3. Blanch sliced carrots for 2 minutes or small whole carrots for 5 minutes.", "4. Cool immediately in ice water and drain.", "5. Pack with ½-inch headspace, seal, label and freeze."]
        ),
        "Carrots-Pickling": (
            requirements: ["Carrots", "Vinegar of specified acidity", "Water", "Sugar", "Pickling or canning salt", "Specified spices", "Vegetable peeler", "Knife and cutting board", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash, peel and cut carrots into ½-inch rounds.", "2. Prepare the specified vinegar, water, sugar and salt mixture.", "3. Simmer carrots in the mixture for approximately 10 minutes.", "4. Add the required spices and carrots to hot jars.", "5. Cover with pickling liquid, leaving ½-inch liquid headspace.", "6. Process in a boiling-water canner as directed."]
        ),
        "Carrots-Sugaring": (
            requirements: ["Carrots", "Pears", "Crushed pineapple", "Sugar", "Lemon juice", "Pectin", "Specified spices", "Grater", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash, peel and grate carrots.", "2. Prepare the additional fruits specified in the recipe.", "3. Measure sugar, acid, spices and pectin.", "4. Combine and cook according to the tested recipe.", "5. Fill prepared canning jars.", "6. Process according to the recipe."]
        ),
        
        // MARK: - Cucumbers
        
        "Cucumbers-Pickling": (
            requirements: ["Fresh pickling cucumbers", "Vinegar of specified acidity", "Water", "Pickling or canning salt", "Dill", "Garlic, if required", "Specified pickling spices", "Sugar, if required", "Knife and cutting board", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash fresh pickling cucumbers.", "2. Trim blossom ends and prepare as directed.", "3. Prepare the tested vinegar and salt mixture.", "4. Pack cucumbers, dill and specified spices into prepared jars.", "5. Add pickling liquid, leaving the required headspace.", "6. Process, cool and check seals according to the recipe."]
        ),
        
        // MARK: - Tomatoes
        
        "Tomatoes-Freezing": (
            requirements: ["Tomatoes", "Knife and cutting board", "Large cooking pot", "Water", "Slotted spoon", "Mixing bowl", "Freezer bags or containers", "Labels and marker"],
            steps: ["1. Select firm, ripe tomatoes and wash them.", "2. Immerse in boiling water for 30 seconds.", "3. Remove skins and cores.", "4. Pack whole or cut tomatoes with 1-inch headspace.", "5. Seal, label and freeze."]
        ),
        "Tomatoes-Pickling": (
            requirements: ["Green tomatoes", "Onions", "Vinegar of specified acidity", "Pickling salt", "Sugar", "Specified spices", "Knife and cutting board", "Mixing bowl", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["1. Wash and slice green tomatoes and onions.", "2. Salt the vegetables and allow them to stand as directed.", "3. Drain and prepare the specified vinegar, sugar and spice mixture.", "4. Simmer vegetables until tender.", "5. Pack into prepared jars with ½-inch headspace.", "6. Process in a boiling-water canner as directed."]
        ),
        "Tomatoes-Sugaring": (
            requirements: ["Tomatoes", "Sugar", "Lemon juice or specified acid", "Pectin, if required", "Specified spices", "Knife and cutting board", "Cooking pot", "Measuring cups", "Stirring spoon", "Canning equipment"],
            steps: ["1. Select and wash suitable ripe tomatoes.", "2. Prepare and measure tomatoes according to the recipe.", "3. Measure the required sugar, acid, spices and pectin.", "4. Cook ingredients in the specified order.", "5. Transfer into prepared jars.", "6. Process according to the tested tomato jam recipe."]
        )
    ]
