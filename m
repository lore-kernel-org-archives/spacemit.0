Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796849;
	b=34lXXDCMsh3r0IIKLalMOdSfTYVJM/oqENQcDwGJYHhHZ/ktDOdp1IcfOpkldib48UVO
	 C7FDppU5/8Em+GOIWE6LfbdSqsfMePOLLdqwLORHh9Rju5BvwEL4lg6jl0K+9aKNQj5ix
	 4kX8QT/eWtN4wmuXcXrKpQCz9L0rdLEd9SHTwTXR0rjklk0fBsAmoeWEFX2HDFVmfxLIZ
	 EqKVXh5s+5uW9fqwntyePN4Wio2/teHZ0nq3UyIMPBkcqDLq5TFLD6VtCUio1YxIYiYpc
	 Lcihi0pLv426f1QGcDUbBXJUwDToxnjJ2dQ7es5oFof7nymDnCYHPOItFMGCVWNZxEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796849;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	b=LJLMiQjrw80O7h9Rv9S+MNVltxcI7P4lEg2AAwdKahrXWxK0qiOODTbHKRqyoFHRBxeL
	 z+r6ffr4iIHgwvq/fROoXZYnOzNVWwO1bLMYqDZEL0iFFMpEjKtnRGiHfll6AIP1YEaMR
	 Lo1GdH4s2VMIaUgmGaP2kNF8ievaGP3J12Iet3WvrYhvTZRqkICR3G/qyYNXjISxMVop7
	 Dd7ze5aATJ8A6aQlVCFpePJYX27qyRWoRyMmxaRdbRgs5b+mq4J5odXXUINaZihJ05X9q
	 SfVLSEM8Sj7/5xoX/w3snmQmANw/EdnAnL9MUdQKM7r/n8NmIgzuSNIMTXMMVm/g+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QlHyUSS5;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA25606A31D
	for <spacemit@lists.linux.dev>; Wed,  9 Dec 2026 06:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QlHyUSS5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796795;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=QlHyUSS5jp5jObhTSUkdCVZo8+FMBbAW5/AcZXXroJdFVMZJoamP+sM20vwqpS1+l
	 zUEASNlTVmki3Dbs0ZsTKpcsCzJKsaCFm0ZgIFpadvdAKHnZXdgSe48V544CAnddgo
	 7R5yRMCB5EiUA+9qf4j6WEhJNKC8+zqPE48R928w=
X-QQ-mid: zesmtpgz1t1796796793td8371774
X-QQ-Originating-IP: +Na4XA5k7ZrQ5lCj8642lf+RRHG0xI/y18IzNsB5uMA=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:10 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8162604158884591510
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:49 +0000
Subject: [PATCH v6 5/5] MAINTAINERS: Add entry for SpacemiT timer
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-spacemit-soc-timer-v6-5-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=896;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JFB+ADNoy1EOzitKWB71dWZr9eVlaWb5pgrLhSxP8c0=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH+MOzRF2Zw1tvqzVa+hTnbL+4Kovhgxigd+ZSjJ1H
 RYFBNZ0lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATOTLTYa/Et9i16Vxp9iwP2KZ
 dfqBME/o5nuVqso/MsS0Sr7eOSb4guEP5wHRoKumx1a9XKRvcKfM9ffKiDmcyuUuMsbrZycuU1P
 kAgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: McfvTdNTSvcBHVYAeGPTaSw34nT2t1efx3Ypejo4shSw5o9I/GsQfdCh
	mBnO6RSAKWmjKcGic3EENAvCjxo+jxonwtWUI/twQTAwvaelNFpnKr9oBuHWBNxrlXW3sr1
	uDS0aYiE189nfASZhv2iH+J1Ag76aNimayIHjDb40LyPnb5DRpcPGP7a/NGbkS2q3F8HYw4
	4foXn/EhdgSKkZCCK/8tBF0yrFv0xNHvtbjZF4mvN6hxY3hNNccsSS5IHeq6UuG++mFnws6
	hCPXgUsJ7hMbXjvMEjo1phuD7+V2IzqFPebPEWV2gSrqWrpxuglxDVacqloB71DwI+cX9BB
	XofUZwIhUGDoew8NzxPltsYHQrKFQqcvvaUW/m7syPYVrb4QcUU02KX6w8Qg87SMGLQnrvp
	4Skmn3fpn4iB27+JiWyv+B0cmXiyNHhIq2CBAHHHr4trQ2s7fSs99rDsz070s3iBZj7fFZs
	nz9Agic1FW87OVw0cRzEN/fA06IlHHzrRcc6+1yStdHb7sUqGVuJxumBUwtYHW8WQjYwwvq
	G281ma6rdpnB20pTBOf1GT0zBR8DXF7rg1PugmJRIW1dhsgSOnvM9OzNhTSzqI5QpArsk6W
	1YROFYac0mDL4juNWoUhS7oQ24aZbFvoSSIniy6ZlBVI41CzBRVJqkyDmjTl7Y3DwzTND5/
	lC900C3xzC0hwAfV8n1DtuKGH0EPgEP6K8JyxTUSEhNk6cW3nd2EmGFkSqRGb0PX+eflb68
	SUq5OWmcNyeDEpMjdoKPWTLXo+bive1ANbCTlLR5Op0hLk7feP1YaU7Z3SSUH7AhgHdoA/s
	fLQfRL76LOLBrTuwHr65e4VKt34UxK91rUH2eS0ddFy6HqRXeNCcc+AtQgHqmRBrg7sxdgq
	XRXzhBlrUiblrTNqcPbFBwCooE7IPXNCJKSRMR3D9kvvS35LTqiZQ51uCEd+VgvOozrATaB
	9WYYStzybUkxPWC+UuYyAgGzACFZKLuSLEbac/A7dsAIIcyraG3hkyiIiUV1gQ5ypD9IORA
	Vj9xb9jnPeH/ixH6jcdHGGntt1/b/MN8N/EbkAtPQ+cRtJLV2DqmmRwyVNQgmmvAA6q+ihp
	f44iBV+ryPUnZbu5F+bCS2cAta8H1QRWXP1BsxYLyyxskWH/w/YC1zNj9r6xrLgIg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Add a maintainer entry for the SpacemiT K1/K3 timer binding and
clocksource driver.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..e607e9cb07a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26372,6 +26372,12 @@ S:	Maintained
 F:	drivers/reset/spacemit/
 F:	include/dt-bindings/reset/spacemit,k3-resets.h
 
+SPACEMIT TIMER DRIVER
+M:	Troy Mitchell <troy.mitchell@linux.spacemit.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
+F:	drivers/clocksource/timer-spacemit.c
+
 SPANISH DOCUMENTATION
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 R:	Avadhut Naik <avadhut.naik@amd.com>

-- 
2.56.0

