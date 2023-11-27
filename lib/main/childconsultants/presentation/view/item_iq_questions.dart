
import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';

//import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';

//import 'package:flutter/cupertino.dart';

//import 'package:get/get.dart';


class ItemQuestions extends BaseStatefulWidget {
  QuestionsDTO item;
 // List<QuestionsDTO> list;

  //final Function? onItemSelected;

  ItemQuestions(this.item);// : super(key: key);//this.list,, {Key? key, this.onItemSelected}

  @override
  State<ItemQuestions> createState() => _ItemQuestionsState();
}

class _ItemQuestionsState extends State<ItemQuestions> {

  @override
  Widget build(BuildContext context) {
    //var option =widget.item.options!.join(',');

      return Column(
        children: [
          ListTile(
            leading: Text(widget.item.number.toString()),
            title: Text(widget.item.question!),
            subtitle: Text(widget.item.options.toString() ),
          ),
        /*  InkWell(
            onTap: () => {
              setState(() {
                for(QuestionsDTO m in widget.list){
                  m.isSelected = false;
                }
                widget.item.isSelected = true;
              }),
              if (widget.onItemSelected != null)
                {widget.onItemSelected!(widget.item)},
            },
            child: Text(widget.item.options!),

          )*/

        ],
      );


  }
}
