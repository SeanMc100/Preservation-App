//
//  Instructions.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 12/1/26.
//

import Foundation



let preservationGuides: [String: (requirements: [String], steps: [String])] = [
        
        // MARK: - Apples
        
        "Apples-Freezing": (
            requirements: ["Apples", "Knife and cutting board", "Vegetable peeler", "Apple corer", "Ascorbic acid", "Mixing bowl", "Baking tray", "Freezer bags or containers", "Labels and marker"],
            steps: ["Wash, peel and remove the core.", "Cut into slices.", "Treat with ascorbic acid following the recipe to reduce browning.", "Freeze slices on a tray or pack using the recommended dry-pack method.", "Seal, label and freeze."]
        ),
        "Apples-Pickling": (
            requirements: ["Apples", "Vinegar of specified acidity", "Sugar", "Cinnamon and specified spices", "Ascorbic acid", "Knife and cutting board", "Cooking pot", "Canning equipment"],
            steps: ["Wash, peel, slice and core apples.", "Treat slices to prevent browning.", "Prepare the specified spiced vinegar and sugar syrup.", "Cook apple rings in the syrup.", "Pack into prepared jars with ½-inch headspace.", "Process according to the tested recipe."]
        ),
        "Apples-Sugaring": (
            requirements: ["Apples", "Sugar", "Water", "Pectin, if required by recipe", "Large cooking pot", "Jelly bag or cheesecloth", "Measuring cups and spoons", "Canning jars, lids and bands", "Jar lifter and funnel", "Boiling-water canner"],
            steps: ["Wash and chop tart apples without removing peels or cores.", "Add the specified water and simmer for 20–25 minutes.", "Strain the fruit to collect juice.", "Combine juice, sugar and any selected recipe ingredients.", "Cook to the required gel point.", "Fill prepared jars with ¼-inch headspace and process as directed."]
        ),
        
        // MARK: - Pears
        
        "Pears-Freezing": (
            requirements: ["Pears", "Sugar and water for syrup", "Ascorbic acid, as directed", "Knife and cutting board", "Vegetable peeler", "Cooking pot", "Measuring cups", "Freezer-safe containers", "Labels and marker"],
            steps: ["Wash, peel and core firm pears.", "Cut into slices.", "Heat in 40% sugar syrup for 1–2 minutes.", "Drain, cool and cover with cold 40% syrup in freezer containers.", "Leave recommended headspace, seal, label and freeze."]
        ),
        "Pears-Pickling": (
            requirements: ["Pears", "Vinegar of specified acidity", "Sugar", "Cinnamon and cloves, as directed", "Ascorbic acid", "Knife and peeler", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash, peel and prepare suitable pickling pears.", "Treat with ascorbic acid to prevent discoloration.", "Prepare the specified vinegar, sugar and spice syrup.", "Simmer pears in the syrup for 20–25 minutes.", "Pack into hot jars with syrup and ½-inch headspace.", "Process in a boiling-water canner as directed."]
        ),
        "Pears-Sugaring": (
            requirements: ["Pears", "Sugar", "Lemon", "Water", "Knife and cutting board", "Vegetable peeler", "Large cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash, peel, core and cut pears.", "Prepare the specified sugar syrup.", "Cook pears with the syrup, remaining sugar and lemon.", "Refrigerate the mixture for 12–24 hours as directed.", "Reheat and fill prepared jars with ¼-inch headspace.", "Process according to the tested recipe."]
        ),
        
        // MARK: - Blueberries
        
        "Blueberries-Freezing": (
            requirements: ["Blueberries", "Sorting bowl", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["Select ripe berries and remove stems and damaged fruit.", "Leave unwashed for better skin texture when dry freezing.", "Spread berries in a single layer on a tray.", "Freeze until firm, then transfer to freezer containers.", "Seal, label and freeze. Wash before using."]
        ),
        "Blueberries-Sugaring": (
            requirements: ["Blueberries", "Sugar", "Pectin, if required", "Lemon juice, if required", "Potato masher", "Large cooking pot", "Measuring cups and spoons", "Stirring spoon", "Canning equipment"],
            steps: ["Wash blueberries and remove stems.", "Crush and measure the berries.", "Measure sugar, pectin and acid as required by the chosen blueberry jam recipe.", "Combine and cook ingredients in the specified order.", "Fill prepared jars with the required headspace.", "Process and store according to the recipe."]
        ),
        
        // MARK: - Raspberries
        
        "Raspberries-Freezing": (
            requirements: ["Raspberries", "Colander or strainer", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["Select ripe, firm raspberries.", "Rinse gently and drain.", "Arrange in a single layer on a tray.", "Freeze until firm and transfer to freezer containers.", "Seal, label and freeze."]
        ),
        "Raspberries-Sugaring": (
            requirements: ["Raspberries", "Sugar", "Pectin, if required", "Mixing bowl", "Potato masher or fork", "Measuring cups", "Cooking pot", "Canning equipment or freezer-safe containers, depending on recipe"],
            steps: ["Wash, drain and sort raspberries.", "Crush and measure the fruit.", "Add the specified sugar.", "Cook and stir until the mixture reaches the required gel point.", "Fill prepared jars, leaving ¼-inch headspace.", "Process in a boiling-water canner as directed."]
        ),
        
        // MARK: - Strawberries
        
        "Strawberries-Freezing": (
            requirements: ["Strawberries", "Colander", "Knife or strawberry huller", "Cutting board", "Baking tray (optional)", "Freezer bags or containers", "Labels and marker"],
            steps: ["Select ripe, firm strawberries.", "Wash, drain and remove green tops.", "Leave whole or slice.", "Freeze using the recommended unsweetened tray-pack method, then transfer to freezer containers.", "Seal, label and freeze."]
        ),
        "Strawberries-Sugaring": (
            requirements: ["Strawberries", "Sugar", "Appropriate pectin", "Water, if required", "Mixing bowl", "Potato masher or fork", "Measuring cups", "Saucepan, if required", "Freezer-safe containers", "Labels and marker"],
            steps: ["Wash strawberries and remove green tops.", "Crush and measure the fruit.", "Mix with the specified sugar.", "Prepare powdered pectin according to the tested recipe.", "Combine fruit and pectin mixture.", "Fill suitable containers and refrigerate or freeze following the recipe's setting instructions."]
        ),
        
        // MARK: - Carrots
        
        "Carrots-Freezing": (
            requirements: ["Carrots", "Vegetable peeler", "Knife and cutting board", "Large cooking pot", "Water", "Ice", "Large mixing bowl", "Colander", "Timer", "Freezer bags or containers", "Labels and marker"],
            steps: ["Wash, peel and remove the tops.", "Slice, dice or leave small carrots whole.", "Blanch sliced carrots for 2 minutes or small whole carrots for 5 minutes.", "Cool immediately in ice water and drain.", "Pack with ½-inch headspace, seal, label and freeze."]
        ),
        "Carrots-Pickling": (
            requirements: ["Carrots", "Vinegar of specified acidity", "Water", "Sugar", "Pickling or canning salt", "Specified spices", "Vegetable peeler", "Knife and cutting board", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash, peel and cut carrots into ½-inch rounds.", "Prepare the specified vinegar, water, sugar and salt mixture.", "Simmer carrots in the mixture for approximately 10 minutes.", "Add the required spices and carrots to hot jars.", "Cover with pickling liquid, leaving ½-inch liquid headspace.", "Process in a boiling-water canner as directed."]
        ),
        "Carrots-Sugaring": (
            requirements: ["Carrots", "Pears", "Crushed pineapple", "Sugar", "Lemon juice", "Pectin", "Specified spices", "Grater", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash, peel and grate carrots.", "Prepare the additional fruits specified in the recipe.", "Measure sugar, acid, spices and pectin.", "Combine and cook according to the tested recipe.", "Fill prepared canning jars.", "Process according to the recipe."]
        ),
        
        // MARK: - Cucumbers
        
        "Cucumbers-Pickling": (
            requirements: ["Fresh pickling cucumbers", "Vinegar of specified acidity", "Water", "Pickling or canning salt", "Dill", "Garlic, if required", "Specified pickling spices", "Sugar, if required", "Knife and cutting board", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash fresh pickling cucumbers.", "Trim blossom ends and prepare as directed.", "Prepare the tested vinegar and salt mixture.", "Pack cucumbers, dill and specified spices into prepared jars.", "Add pickling liquid, leaving the required headspace.", "Process, cool and check seals according to the recipe."]
        ),
        
        // MARK: - Tomatoes
        
        "Tomatoes-Freezing": (
            requirements: ["Tomatoes", "Knife and cutting board", "Large cooking pot", "Water", "Slotted spoon", "Mixing bowl", "Freezer bags or containers", "Labels and marker"],
            steps: ["Select firm, ripe tomatoes and wash them.", "Immerse in boiling water for 30 seconds.", "Remove skins and cores.", "Pack whole or cut tomatoes with 1-inch headspace.", "Seal, label and freeze."]
        ),
        "Tomatoes-Pickling": (
            requirements: ["Green tomatoes", "Onions", "Vinegar of specified acidity", "Pickling salt", "Sugar", "Specified spices", "Knife and cutting board", "Mixing bowl", "Cooking pot", "Measuring cups", "Canning equipment"],
            steps: ["Wash and slice green tomatoes and onions.", "Salt the vegetables and allow them to stand as directed.", "Drain and prepare the specified vinegar, sugar and spice mixture.", "Simmer vegetables until tender.", "Pack into prepared jars with ½-inch headspace.", "Process in a boiling-water canner as directed."]
        ),
        "Tomatoes-Sugaring": (
            requirements: ["Tomatoes", "Sugar", "Lemon juice or specified acid", "Pectin, if required", "Specified spices", "Knife and cutting board", "Cooking pot", "Measuring cups", "Stirring spoon", "Canning equipment"],
            steps: ["Select and wash suitable ripe tomatoes.", "Prepare and measure tomatoes according to the recipe.", "Measure the required sugar, acid, spices and pectin.", "Cook ingredients in the specified order.", "Transfer into prepared jars.", "Process according to the tested tomato jam recipe."]
        )
    ]
