Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466551;
	b=Rn7gzqgQYhyYe12K38dxU5CocF+JkzIEUZZoJkWZMf4dqymzkUKA6pZhJoSzmEWw85K2
	 GX5SamcT8mltrL9CFGSuQW9BWMsyeUlV9Qn4NViNQH7xnvwbHP2ZdVR7cJvQKB6N7mNt6
	 cdTAv/Ls3c3VbvqnbINxVbXDDDOrEDdhvlMTf7gszXs7kVQDKkbH9g4lMaLb6Y65+Z9uj
	 cJ/l4M7mFFZhalZIaAD8KJzx4rfsKZs4DEPyMs3xxFeypGLg0juZxjzwrV2dgmVQ5sxZA
	 ot7XHFi8Tnga5Es6bHm6ObSIRi31W6wPGw8/lI+Avl1Z7raCGdhp4A82cDMUv8IMvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
	b=HSCuzDrh4c2Gbi7oaGCSUTv0C5SV30Wf1/yLDM3X5ZEkX5kdAbX/uWqjpYsBJn3cjlBu
	 p1iQ1wDzcHu1WAR8hl7fWtBzpnSyAzt/T1bUQiqEvJrnciLuMGE0L/bURFEtkJuu2Upge
	 /3aKFj1mt+iuSSdAtvj1uLgAd7YRn7Tj2v5zHOuUUndoGzgMqS816Q0lzs6Iv2AqQlgeb
	 SM7W0Xk7PKwItyymboeBw3d62CsfK9CbLK+uNnnwX0CrrafC89qqx1Kv5IPS9SeAVColc
	 jKYy6cp7g6aY9El6QV8MR3gIMTR8A9kqfgSJFl7WfhG0znhUzTznG8lX9KeHSx4oCjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llzjrScM;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EECD606A33C
	for <spacemit@lists.linux.dev>; Thu, 17 Dec 2026 00:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EECD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=llzjrScM
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560471cf7afso2215051cf.1
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 16:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466549; x=1798071349; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=llzjrScMJCSV4VB8kJy7793ok8Cwxnds4xvVgSxx/4EDbkRM5WtAbTw8J8kons9i6O
         XdyL+Xg2Jebte3mUFg8sORh2PodSQ6+GHVi0/0u+WkXLLX/Z1PEAdHdQvSr/quf0lnD4
         j/O8Z/OnV0UNm7AWMY5jGVNScfFpjgn1YQV5ymjSawLXykN/A8kqY4rQhZISuCeFvnER
         BICf66ddNTLhYCdx2HNFsnKa+rLf7SOoVsjYCKKjKTTgPC4sxXeMtpx+vPUohLP3SUF1
         geUGugolULAbnDrtpJy7XmBvPQu5Jv7cw6SNrKVa3/Osmh1re7C8HkB7Ss+0ACuwvhd1
         fg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466549; x=1798071349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=CUs3h1Rgr1pnJTipEEtzNYDrG/Yv32c5pg5UqXQ0rHouCXaog6jGvWbAma2LzSbHkA
         g8FA0JVKMJm9cXcI1iTS0k9rGDM8504bwYx7D94M+mXcng3Vva17ec/leac019V8GgSq
         tCwjHLSb6d76cdXHyvN1w1nhrsrIHtSq2sM4Qytrdmch7ZLyCg0tISUNsxCKuoVnMksf
         A6bC/VHLZk6B57wBYdERVd2WmrDyc6NW6vY3CH8BG2GCL/Z3ZvLDFzG5uTYwk1cj7B+H
         NEprTqqtMvbWHLp0kvUsmjeWYI/krI1HISVEyyOGFwY5J24VTqUkQo5fU78C5GS/s4cD
         sbXQ==
X-Forwarded-Encrypted: i=1; AL+hErGxv1NQy8RrY7REC9ENvarVacSSy5uS1yA2hORc1Fd94CdKVV6/68qZqI7uetjVS93xBhqpfnK7DQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHj+6ur+WpVQy843Aqcsgl6au0xbMcp16HgPuNAxFZ+2zt/HZIa
	8xKSYTAj/drzoQMDa513IMJDKBNGxF07jhtmZ1tbyXd6gFWQvEduNUAATUu+sqKFFCytY8TYW0B
	e17uB6qJkiw==
X-Received: from qvrr15.prod.google.com ([2002:a05:6214:c8f:b0:91e:a5c6:343])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:309:b0:55e:323d:7828
 with SMTP id d75a77b69052e-5603ff9d1f5mr52629871cf.65.1797466548010; Wed, 16
 Dec 2026 16:15:48 -0800 (PST)
Date: Wed, 16 Dec 2026 19:15:47 -0500
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Message-ID: <willemb.17d233ba165a1@google.com>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: Willem de Bruijn <willemb@google.com>
To: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, "=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=" <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Wei Fang <wei.fang@nxp.com>, 
	Clark Wang <xiaoning.wang@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Heiko Stuebner <heiko@sntech.de>, 
	Yixun Lan <dlan@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, Inochi Amaoto <inochiama@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, 
	Shenwei Wang <shenwei.wang@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Maxime Ripard <mripard@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Claudiu Beznea <claudiu.beznea@microchip.com>, 
	Paul Cercueil <paul@crapouillou.net>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Po-Yu Chuang <ratbert@faraday-tech.com>, Shawn Guo <shawnguo@kernel.org>, 
	NXP Linux Team <linux-imx@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, David Wu <david.wu@rock-chips.com>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, Joseph Telaak <joseph@telaak.dev>
Content-Type: text/plain; charset="utf-8"

Joseph Telaak via B4 Relay wrote:
> From: Joseph Telaak <joseph@telaak.dev>
> 
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> Define the properties in each binding that uses them, and drop them
> from the common schema. Those are the 16 bindings with nodes that take
> their MAC address from nvmem, in net-next or queued in linux-next,
> ethernet-switch-port.yaml for the switch ports that do, and four
> bindings that listed the properties as "true", leaving the constraint
> to the common schema. Each allows the single mac-address cell, as
> before. The users were found by running dtbs_check on both trees, on
> arm, arm64, mips and riscv, the only architectures whose device trees
> use nvmem cells, without the properties in the common schema.
> 
> A binding that does not list the properties no longer allows them, so a
> board can take its MAC address from nvmem only where its controller's
> binding does.
> 
> Suggested-by: Rob Herring <robh@kernel.org>
> Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

This needs a device tree binding maintainer ACK.

I see the Suggested-by, but that is not quite the same.
