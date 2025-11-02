#let title(discipline, verifier, topic, speciality_code, variant, student_group, student) = {
  let code = student_group.at(5)

  align(center)[
  Министерство образования Республики Беларусь \
  Учреждение образования "Белорусский государственный университет \
  информатики и радиоэлектроники"
  ]

  v(1em)
  align(left)[
    Факультет компьютерных систем и сетей \ \
    Кафедра электронных вычислительных машин \ \
    Дисциплина: #{discipline}
  ]
  v(3em)
  align(right)[
    К ЗАЩИТЕ ДОПУСТИТЬ \ \
    \_\_\_\_\_\_\_\_\_\_ #{verifier}
  ]
  v(5em)
  align(center)[
    ПОЯСНИТЕЛЬНАЯ ЗАПИСКА \
    к курсовому проекту на тему \ \
    #{topic} \ \
    БГУИР КП #{speciality_code} #{code}#{variant} ПЗ
  ]
  v(5em)
  align(right)[
    #grid(columns: 2)[
        Студент: гр. #{student_group} #{student} \ \
        #align(left)[Руководитель: #{verifier}]
    ]
  ]
}
