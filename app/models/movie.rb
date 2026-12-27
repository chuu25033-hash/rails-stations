class Movie < ApplicationRecord
  validates :name,
            presence: { message: "タイトルを入力してください" },
            uniqueness: { message: "同じタイトルの映画がすでに登録されています" },
            length: { maximum: 160, message: "タイトルは%{count}文字以内で入力してください" }
  validates :year, length: { maximum: 45, message: "公開年は%{count}文字以内で入力してください" }
  validates :image_url,
            length: { maximum: 150, message: "画像URLは%{count}文字以内で入力してください" },
            format: { with: %r{\Ahttps?://\S+\z}, message: "画像URLはhttp://またはhttps://で始まるURLを入力してください", allow_blank: true }
  validates :is_showing, inclusion: { in: [true, false], message: "上映中かどうかを指定してください" }
end
