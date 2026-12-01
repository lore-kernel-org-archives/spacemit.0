Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148683;
	b=eX1b0wyZakFxYBLQkn5Yf4tvhP5CfEOmFk4AI+nBepbRs7s0l1nOsoBaV0grRgpU8fCT
	 tg+cVrynEaoYGBmQNR9r1IaRZlsxUwGY5ep+KMmGcf7sGKlCxliTXEEvzyTLhrUdAFdRw
	 fv2WvvzH8U+puvkKOWF30coGM4bdsxq1BqAGbLurDJGlv+9Sg2vjPNztRbiUCDh3Tv6Ks
	 zQYEXKsbWvd1bE/ZFeR+shLscUWAvj3+MTmx6lie/LUfXNrx1ZL22khxJENRZIVs1OBmk
	 3eluaHjxUzgvlMup8NC2MNHP/jtgd2lSB43Uvs7zg3jWuD+Jo550fCPmEj6lgZpSKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148683;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t/1Ic+3iFTwfejt6O4amO5kf489FVZ8JEN/iSpDMjs0=;
	b=kf62NjHEsyEDhgmIa+B5IWbyLPRTIkQtjJ1JFj/pBI0blRTpbug1PtqHDDY0HJE01aYF
	 16WfxEFRuaU0LtALi0gdxVorn3jGfO4EmibvGeJJLTHK305+pC7agOUlji9O3/p22C+2Q
	 sI1/LxL77vU7YqEeZYIaNVKTUzbOsrEpjdEQOcg9+capLU6E+EmZ1URt2lwVY+3ItGOOK
	 qnJTJB4n7F5ITPNRKoZgSy+9lHpM/jp8uVEsK79RO9URaciU6Vs9TFgPayK8txibKsTTp
	 PaMr900yQcL9gtYb5V/BrjWxOGcdRJIp7eaA5wWBN75UUljF2CgZoz6abkIAvl+hxJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=qoXC3uuQ;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C02606A320
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 18:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C02606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=qoXC3uuQ
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id C451C20D4CBB;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 9C68B20D4CB6;
	Tue,  1 Dec 2026 19:11:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 9C68B20D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148681;
	bh=t/1Ic+3iFTwfejt6O4amO5kf489FVZ8JEN/iSpDMjs0=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=qoXC3uuQScIHWXHPLyGEa0ZS+IH4eSLZVIp72iwMT5VXKt/EUIXU6dwrDp4TIhAOb
	 QT3K6XGjaSnlSk6z9HlLR89ok62s0EM0qOkNmCnc8G9rfGQO2xn69mnEEWCMeESbMm
	 8ONjv67rDp5nmyTeUBLRWM4DeN8DQGzehjV3N2xvZhFRpbahevLp4IfGHGT7dyG+/j
	 bXwKJPVt/Hyn2iPo3Fcb7oVXWYaqqplL0nu6rLh4aohKzSB1mk9cyS83oiQjOVmueL
	 Pcv/5Bpuu7w0vDtDAb53MRLqsOA9yrXqlVTtmXL1jHqEzp2vpp877hCBeS5dk1hx/O
	 ETTeuB2l7gA3g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id MHPLkxxWT3Nn; Tue,  1 Dec 2026 19:11:21 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id D2CFC20D4CBB;
	Tue,  1 Dec 2026 19:11:20 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Liu Changjie <liucj1228@outlook.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	linux-can@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0 controller
Date: Tue,  1 Dec 2026 19:10:44 +0100
Message-ID: <20261201181104.1436476-2-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Liu,

Tested on a Banana Pi BPI-F3, v7.4-rc5 (patch 3 needed a small manual
fix to apply there), with can0 enabled in the board DT. The controller
probes at 80 MHz, and in internal loopback mode 100/100 classic frames
(500 kbit/s) and 100/100 CAN FD frames (64 bytes, 1/5 Mbit/s) come back
with no errors. No transceiver on my side, so the pins are untested.
W=3D1, dtbs_check and dt_binding_check are clean.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
