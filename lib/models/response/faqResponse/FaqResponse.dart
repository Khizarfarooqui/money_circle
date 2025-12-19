class FaqResponse {
  FaqResponse({
    this.success,
    this.message,
    this.data,
  });

  FaqResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Faqs.fromJson(v));
      });
    }
    success = json['success'];
    message = json['message'];
  }

  bool? success;
  String? message;
  List<Faqs>? data;

  Map<String, dynamic> toJson() {
    final map = toJson();
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  static Map<String, dynamic> mock() {
    return {
      "success": true,
      "message": "FAQ fetched successfully",
      "data": [
        {
          "_id": "666721a2f533ed3a35790a87",
          "question": "Q: How do I Add a New Review?",
          "answer": "A: There are several ways that you can ‘Add a Review’ on Xplorer.\n1.\tTo create a ‘Custom Pin’ within the ‘Map’ tab you can push the + button in the bottom right corner, you can also ‘long press’ anywhere on the screen. \nYou will also see the + button at the top right corner of most screens so you can easily add a review. \n•\tYou can then select one or more categories that you think the review should be in and press ‘Next’.\n•\tYou can then select one or more Subcategories that you want for the review and press ‘Next’.\n•\tThen you will need to fill out the name of the pin and the address of the pin you would like to create. All other fields are optional.\n•\tYou then can either click on ‘Add a Review’ if you would like to review your pin or simply press ‘Save’ and your pin will be created and show up on your personal map.\n•\tIf you press ‘Add a Review’ you will need to follow the following seps:\n•\tYou can then select the number of ☆ and \$ that you would like to give..\n•\tThen you can either select from the pre-loaded ‘Quick Review’ options or select the ‘Write a Review’ option if you would like to write a more in depth review. \n•\tThen you can either upload some photos or simply press ‘Submit’\n\n2.\tTo review an existing business you need to do the following:\n•\tGo onto the ‘Map’ tab and either type in the name of the business in the ‘Search Bar’ at the top of the page or zoom into a location and press the business name when it shows up on the map.\n•\tSelect ‘Write a Review’\n•\tYou can then select one category that you think the review should be in and press ‘Next’.\n•\tYou can then select one Subcategory that you think the review should be in and press ‘Next’.\n•\tYou can then select the number of ☆ and \$ that you would like to give..\n•\tThen you can either select from the pre-loaded ‘Quick Review’ options or select the ‘Write a Review’ option if you would like to write a more in depth review. \n•\tThen you can either upload some photos or simply press ‘Submit'",
          "isActive": true,
          "createdAt": "2024-06-10T15:54:10.240Z",
          "updatedAt": "2024-06-10T15:54:10.240Z"
        },
        {
          "_id": "666721d1f533ed3a35790a8b",
          "question": "Q: Can I add new Categories/Sub-categories?",
          "answer": "A: No, but you can suggest a new Category or Sub-category if you think that Xplorer needs one. \nTo do this you need to do the following:\n•\tGo to Your Profile Page, \n•\tSelect the ‘Settings’ icon in the top right corner,\n•\tScroll down to ‘Help’,\n•\tSelect ‘Make a Suggestion’,\n•\tFinally just type in what you would like to see in future Xplorer updates i.e. can you please add Italian Cuisine to Food Category.\n•\tThen press ‘Submit’ and if you’re suggestions meets our requirements then we will add it to the list and you will be notified and we will add it to the database and you will see it next time you log on to Xplorer.",
          "isActive": true,
          "createdAt": "2024-06-10T15:54:57.851Z",
          "updatedAt": "2024-06-10T15:54:57.851Z"
        },
        {
          "_id": "666721ecf533ed3a35790a8f",
          "question": "Q: How do I Search for Places that have been reviewed?",
          "answer": "A: To Search for Places that have been reviewed in Xplorer you will need to do the following:\n•\tOn the bottom bar press on the ‘Search’ tab on the bottom bar,\n•\tThen you will need to press on ‘Places’,\n•\tYou can then Select one or multiple Categories that you would like to view,\n•\tClick on ‘Next’,\n•\tYou can then either select Sub-Categories or just select ‘Search’,\n•\tYou will then be taken to the Results page, \n•\tYou can then filter down then results based on your distance by adjusting the slide bar also you can choose the number of stars of cost filter,\n•\tThen press ‘Search’,\n•\tYour results will show up in the next screen.",
          "isActive": true,
          "createdAt": "2024-06-10T15:55:24.968Z",
          "updatedAt": "2024-06-10T15:55:24.968Z"
        },
        {
          "_id": "66672204f533ed3a35790a93",
          "question": "Q: How do I Request a Recommendation?  ",
          "answer": "A: To Request a Recommendation from your contacts in Xplorer you will need to do the following:\n•\tOn the bottom bar press on the ‘Profile’ tab,\n•\tYou will then press ‘Request a Recommendation’,\n•\tYou will then need to press ’@Tag People’ and select as many people as you would like from the drop down menu,\n•\tYou can then type in your request and press ‘Post’,\n•\tThose users will then get sent your request in their Messages Inbox.",
          "isActive": true,
          "createdAt": "2024-06-10T15:55:48.314Z",
          "updatedAt": "2024-06-10T15:55:48.314Z"
        },
        {
          "_id": "66672222f533ed3a35790a97",
          "question": "Q: What is the Bucket List Feature & How do I Save Places to My Bucket List?",
          "answer": "A: The ‘Bucket List’ feature allows you to save things that your contacts have done so you can remember the places you want to go to. To be able to save things to your ‘Bucket List’ can be done a number of ways:\n1.\tTo add from one of your contact Profile Page you will need to do the following:\n•\tWhen on a contacts ‘Profile Page’ press on a pin that they have done,\n•\tThen press ‘View Detail’,\n•\tThen press ‘Add to Bucket List’,\n•\tThis will then show on your Bucke List to view whenever you want.\n2.\tTo add from the ‘Map’ tab you will need to do the following:\n•\tPress on a Review that a contact has done,\n•\tThen press ‘Add to Bucket List’,\n•\tThis will then show on your Bucke List to view whenever you want.\n3.\tTo add from the ‘Reviews’ tab you will need to do the following:\n•\tAfter you have completed a Search with your required filters,\n•\tPress on a Review that a contact has done,\n•\tThen press ‘Add to Bucket List’,\n•\tThis will then show on your Bucke List to view whenever you want.\n4.\tTo add from the ‘Home Feed’ tab you will need to do the following:\n•\tPress on a Review that a contact has done,\n•\tThen press ‘Add to Bucket List’,\n•\tThis will then show on your Bucket List to view whenever you want.",
          "isActive": true,
          "createdAt": "2024-06-10T15:56:18.098Z",
          "updatedAt": "2024-06-10T15:56:18.098Z"
        },
        {
          "_id": "666722d7f533ed3a35790aa9",
          "question": "Q: What is the My Places Feature & How do I Add Places to it?",
          "answer": "A: The ‘My Places’ feature allows you to add & sort places that you have been to so you can easily see them share them with other people.\nTo be able to Create a Collection you will need to do the following:\n•\tGo to the ‘Profile’ tab,\n•\tPress ‘My Places’,\n•\tPress the + button,\n•\tType in a Name for your collection,\n•\tPress ‘Save’\n•\tYour Collection Folder will be in ‘Places’.\nYou can add as many Collections as you like to save all the places that you have been or would like to go.\n\nAdding a place to a collection that you have created can be done in a number of ways:\n1.\tWhen on the ‘Map’ tab you will need to do the following:\n•\tSelect a user generated pin or a location on the Map,\n•\tPress ‘+ Add to Collection’,\n•\tSelect what Collection Folder you want to use,\n•\tPress ‘Add to Collection.\nYou can add a new Collection Folder by pressing the + button at the bottom right of the screen.\n2.\tWhen on the ‘Places’ screen you will need to do the following:\n•\tSelect a Collections Folder that you have created,\n•\tWhen in that folder press ‘Edit’,\n•\tThen press the + button in the bottom right,\n•\tYou can select a pin and press ‘+ Add to Collection’,\n•\tThat will then appear in the selected collection\n\n",
          "isActive": true,
          "createdAt": "2024-06-10T15:59:19.040Z",
          "updatedAt": "2024-06-10T15:59:19.040Z"
        },
        {
          "_id": "666722f0f533ed3a35790aad",
          "question": "Q: How do I Search for People?",
          "answer": "A: To Search for People in Xplorer you will need to do the following:\n•\tOn the bottom bar press the ‘Search’ tab on the bottom bar,\n•\tThen you will need to press ‘People’,\n•\tType in the person that you are looking for and press ‘Search’\n•\tYour results will then show up on the next screen.\nIf you would like to Search for All Users to discover new people that you would like to Follow you can do the following while on the ‘Search’ Tab:\n•\tLeave the Search Bar blank,\n•\tSelect ‘Popular’ in the ‘Sort By’ section,\n•\tThen press ‘Search’\nThis will then bring up Users with the most Followers.\n",
          "isActive": true,
          "createdAt": "2024-06-10T15:59:44.580Z",
          "updatedAt": "2024-06-10T15:59:44.580Z"
        },
        {
          "_id": "66672309f533ed3a35790ab1",
          "question": "Q: How do I Search for Reviews?",
          "answer": "A: To Search for Reviews in Xplorer you will need to do the following:\n•\tOn the bottom bar press on the ‘Search’ tab on the bottom bar,\n•\tThen you will need to press on ‘Reviews’,\n•\tYou can then type in a place name in the Search Bar and press ‘Search’\n•\tIf what you are searching for is in Xplorer it will then be brought up on the next page.\nAnother way to do a search is to do the following:\n•\tOn the bottom bar click on the ‘Search’ tab on the bottom bar,\n•\tThen you will need to click on ‘Reviews’,\n•\tThen just push Search,\n•\tYou can then filter down search results by clicking on the filter button located in the Search Bar,\n•\tThere you can select what category (you can also select multiple Categories) of reviews you would like to see (Food, Entertainment, Travel, etc.) \n•\tor you can see Reviews by ‘People you Follow’, ‘Friends Reviews’, ‘Recent Reviews’ or ‘Popular’ Reviews.\n•\tYou can then filter down the number of Star Reviews or Cost,\n•\tYou then press ‘Search’ and results will be in the next page.",
          "isActive": true,
          "createdAt": "2024-06-10T16:00:09.034Z",
          "updatedAt": "2024-06-10T16:00:09.034Z"
        },
        {
          "_id": "6667231ff533ed3a35790ab5",
          "question": "Q: Can I provide Feedback or Make a Suggestion?",
          "answer": "A: To provide feedback or make a suggestion you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ scroll to the bottom of the page and tap on ‘Help’,\n•\tThen you can tap on ‘Make a Suggestion’,\n•\tThen just type out what you would like to suggest and press ‘Submit’. We will then get notified that you have sent us a suggestion and if we like I then we will include in future updates of Xplorer.",
          "isActive": true,
          "createdAt": "2024-06-10T16:00:31.441Z",
          "updatedAt": "2024-06-10T16:00:31.441Z"
        },
        {
          "_id": "66672331f533ed3a35790ab9",
          "question": "Q: If I spot a bug can I report it?",
          "answer": "A: To Report a Bug  you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ scroll to the bottom of the page and tap on ‘Help’,\n•\tThen you can tap on ‘Report a Bug’,\n•\tThen just type out what the big is and we will get if fixed as soon as possible. ",
          "isActive": true,
          "createdAt": "2024-06-10T16:00:49.381Z",
          "updatedAt": "2024-06-10T16:00:49.381Z"
        },
        {
          "_id": "66672345f533ed3a35790abd",
          "question": "Q: Can I Change things that I am Interested in Seeing?",
          "answer": "A: To change things that you are interested in seeing on your ‘Home Feed’ you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ go to ‘Personal Questionnaire’,\n•\tThen you can reselect your options an then press ‘Save Changes’.",
          "isActive": true,
          "createdAt": "2024-06-10T16:01:09.988Z",
          "updatedAt": "2024-06-10T16:01:09.988Z"
        },
        {
          "_id": "66672355f533ed3a35790ac1",
          "question": "Q: Can I Change my Password?",
          "answer": "A: To change your password you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ go to ‘Privacy’,\n•\tFrom there you will need to tap on ‘Change Password’,\n•\tYou will then ned to fill out your Current Password and what you would like your New Password to be and then press ‘Save New Password,.",
          "isActive": true,
          "createdAt": "2024-06-10T16:01:25.671Z",
          "updatedAt": "2024-06-10T16:01:25.671Z"
        },
        {
          "_id": "66672368f533ed3a35790ac5",
          "question": "Q: Can I have my Profile so Only People I Know can Find Me?",
          "answer": "A: Yes. The Xplorer default is allowing anyone to be able to find you. If you would like to have it so only people you know can find you, you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ go to ‘Privacy’,\n•\tYou will then need to deselect ‘Make My Profile Public’. ",
          "isActive": true,
          "createdAt": "2024-06-10T16:01:44.364Z",
          "updatedAt": "2024-06-10T16:01:44.364Z"
        },
        {
          "_id": "66672379f533ed3a35790ac9",
          "question": "Q: How can I change the Xplorer Tier Plan that I am on?",
          "answer": "A: To change the Xplorer Tier Plan that you are on you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ go to ‘Xplorer Plans’,\n•\tYou can then Cancel your current Paid Plan and go to the Free Tier or press ‘Change Plan’,\n•\tYou can then select a different Paid Tier Plan, agree to the T&C and press ‘Continue’,\n•\tYou will then need to enter your card details and press ‘Complete Payment’.",
          "isActive": true,
          "createdAt": "2024-06-10T16:02:01.984Z",
          "updatedAt": "2024-06-10T16:02:01.984Z"
        },
        {
          "_id": "6667238df533ed3a35790acd",
          "question": "Q: Am I able to see a list of Blocked Contacts?",
          "answer": "A: To see a list of users that you have blocked you will need to do the following:\n•\tOn the bottom bar press the ‘Profile’ tab,\n•\tTap on the ‘Settings’ button located at the top right corner,\n•\tWhen in ‘Settings’ go to ‘Blocked List,\n•\tYou will then be able to see who you have blocked and unblock them.",
          "isActive": true,
          "createdAt": "2024-06-10T16:02:21.260Z",
          "updatedAt": "2024-06-10T16:02:21.260Z"
        },
        {
          "_id": "666726b5f533ed3a35790d5c",
          "question": "Q: Am I able to report any comments or users for inappropriate behaviour?",
          "answer": "A: Absolutely, yes, at Xplorer we want everyone to feel safe that the people and reviews that they are seeing are genuine. If you feel you this is not happening you can report to us by doing the following:\n•\tWhen viewing comments press . . .,\n•\tThey press one of the options that you feel is appropriate,\n•\tPress ‘Report’,\n•\tWe will then be sent a notification that a report has been sent and if we find that our User Guidelines have not been met we will remove comment and if a serious breech of Guidelines then we will ban the user.",
          "isActive": true,
          "createdAt": "2024-06-10T16:15:49.160Z",
          "updatedAt": "2024-06-10T16:15:49.160Z"
        },
        {
          "_id": "66672d30f533ed3a35790e6a",
          "question": "Q: My business type is not listed in the options. What can I do?",
          "answer": "A: When in your Business is not listed in our option you will need to do the following:\nIf your business does not fall within one of our options:\n•\tOn your Company Profile page select ‘Edit Company Details’,\n•\tIn the Category section press ‘Edit’,\n•\tOn the ‘Select a Category’ page press ‘+Add Your Own’,\n•\tAnd type in the new Category for you to put your business in,\n•\tPress ‘+ Add’\n•\tYou will be taken back to the ‘Select a Category’ page,\n•\tNow select the Category you have created,\n•\tPress ‘Next’,\n•\tOn the ‘Select a Subcategory’ page press ‘+Add Your Own’,\n•\tAnd type in the new Subcategory for you to put your business in,\n•\tPress ‘+ Add’\n•\tYou will be taken back to the ‘Select a Subcategory’ page\n•\tNow press the Subcategory that you have created,\n•\tPress ‘Next’\n•\tGo back to the Company Information page and scroll to the bottom and press ‘Update Business Profile’\nIf your business falls within one of the Categories we already have but we have missed your business type you will need to:\n•\tOn the ‘Select a Category’ page select what category you believe your business should be in,\n•\tPess ‘Next’\n•\tOn the ‘Select a Subcategory’ scroll to the bottom & press ‘+Add Your Own’,\n•\tAnd type in the new Subcategory for you to put your business in,\n•\tPress ‘+ Add’\n•\tYou will be taken back to the ‘Select a Subcategory’ page\n•\tNow press the Subcategory that you have created,\n•\tPress ‘Next’\n•\tGo back to the Company Information page and scroll to the bottom and press ‘Update Business Profile’",
          "isActive": true,
          "createdAt": "2024-06-10T16:43:28.292Z",
          "updatedAt": "2024-06-10T16:43:28.292Z"
        },
        {
          "_id": "66672e41f533ed3a35790e81",
          "question": "Q: How can I change my company opening hours?",
          "answer": "A: To change your opening hours you will need to do the following:\n•\tOn your Company Profile page select ‘Edit Company Details’,\n•\tOn the ‘Company Information’ page in the Opening Hours section press ‘Edit’,\n•\tToggle the days you want to be open or closed,\n•\tThen press the From & To boxes to change the hours,\n•\tPress ‘Save’\n•\tWhen back on ‘Company Information’ page and scroll to the bottom and press ‘Update Business Profile’",
          "isActive": true,
          "createdAt": "2024-06-10T16:48:01.797Z",
          "updatedAt": "2024-06-10T16:48:01.797Z"
        },
        {
          "_id": "66680f8af533ed3a35790fc2",
          "question": "Q: How do I create a Company Offer?",
          "answer": "A: To create an offer for your customers to use you will need to do the following:\n•\tOn your Company Profile page select ‘Company Offers’,\n•\tWhen on the ‘Your Business Offers’ page press +,\n•\tWhen on the next page fill out ‘Headline for your Offer’, ‘Description’, how long you would like the offer to run for, then fill out the unique code for your customers to show you to redeem the offer,\n•\tThen press ‘Save’.\nTo Edit an offer that you have created you will need to do the following:\n•\tOn your Company Profile page select ‘Edit’,\n•\tWhen on the next page change any fields that you would like altered,\n•\tThen press ‘Save’.",
          "isActive": true,
          "createdAt": "2024-06-11T08:49:14.122Z",
          "updatedAt": "2024-06-11T08:49:14.122Z"
        },
        {
          "_id": "66682193f533ed3a3579106f",
          "question": "Q: How do I create an Advert?",
          "answer": "A: Our adverts are done using geolocation and we allow you to select the distance away from a location that your advertisement will be seen, this is to maximise your effectiveness and not advertise to people that will not be able to visit your business. \nTo create a new advertisement you will need to do the following:\n•\tOn your Company Profile page select ‘Create/Edit an Advert’,\n•\tIf this is the first advert you are creating you will need to press ‘Showcase Your Business’, if not then you will be taken straight to the ‘Your Current Ads’ page,\n•\tThen you will need to press ‘+’ located in the bottom right corner,\n•\tCreate a Headline for your advertisement,\n•\tSelect a Banner to be used that will appear on the Home Feed,\n•\tPress ‘Add a Location’,\n•\tChoose the location of your Business,\n•\tPress ‘Select’,\n•\tYou can then use the slide bar to choose how far away you would like your advertisement to appear on users devices (the larger the distance the more the advertisement will cost),\n•\tYou can then choose how long you would like your advertisement campaign to run for by changing the date ranges,\n•\tThen press ‘Save’.\nTo edit an Advert for your business that you have already created you will need to do the following:\n•\tOn your Company Profile page select ‘Create/Edit an Advert’,\n•\tSelect what current advertisement that you would like to edit,\n•\tThen you will need to press ‘Edit’ located in the top right above your banner,\n•\tYou will then be taken to the ‘Mange Current Ad’ page where you can make any changes you want to that advertisement.\n•\tThen Press ‘Save’.",
          "isActive": true,
          "createdAt": "2024-06-11T10:06:11.224Z",
          "updatedAt": "2024-06-11T10:06:11.224Z"
        },
        {
          "_id": "66682ac8f533ed3a35791073",
          "question": "Q: As a Business User can I add a review?",
          "answer": "A: No. You will not be able to post a review as a business. If you would like to post a review you will need to set up a Personal account.",
          "isActive": true,
          "createdAt": "2024-06-11T10:45:28.283Z",
          "updatedAt": "2024-06-11T10:45:28.283Z"
        },
        {
          "_id": "66682ad8f533ed3a35791077",
          "question": "Q: As a Business User can I message other users?",
          "answer": "A: You will only be able to message people from the personal side of Xplorer if they message you first. This is to stop business harassing users if they post a negative review. ",
          "isActive": true,
          "createdAt": "2024-06-11T10:45:44.987Z",
          "updatedAt": "2024-06-11T10:45:44.987Z"
        }
      ]
    };
  }
}

class Faqs {
  Faqs({
    this.id,
    this.question,
    this.answer,
  });

  Faqs.fromJson(dynamic json) {
    id = json['_id'];
    question = json['question'];
    answer = json['answer'];
  }

  String? id;
  String? question;
  String? answer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['question'] = question;
    map['answer'] = answer;
    return map;
  }
}