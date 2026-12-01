Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105098;
	b=Wq0UPdnzqwQ8BQuha0PHCP2CsPa2X8IPuWgLiE9fUBmPEdvBvOEnb7nz7mw7VH/jUjLp
	 k9UrbyUD7vAuw4YARDKBiEoeTWSgxiKgJbI6TW4A2i5HmsTg8tSQxa11diWCRiH4WgP1j
	 FAhHno2cfayAExMlvf0hTc8EUmlLTGNQvaSzOlrLu1LPc/aok3MeW26mlchV13CCtSuxH
	 j4ABwQeMe/iCfbPYpOi7wk/ppcKHCsYLUkJ245JaJSaq0JrLNlCNuYoNKZuUs0gIX/qz6
	 /8dJG0jVXtxVBxMsFdfx0TR0fW49wYQUxRSQrsPuZ5t5/xQ39FtDNi6o8u9y3y3vv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105098;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=5hoT0tawANfYNRlTToDt4wHxRnNxhy8CE3SjaWoNWYM=;
	b=nM4Zeh7E2jV7vn/KX29RJ6fQJ6H8OgjR4+6/u6K+Ub42Cxf1lO2EQ8A7bTi1JU8u/dJF
	 3z/tZrxGRWosYH3BXVI8vqfAAgvyDFkbV3CvJb4vpz718Cj5vKuZAlMYkjuIhSewg+50J
	 ROuyo7qqwSKlCQXW8dD0JGkyIOLKomLIAEx0oPFecxAydHgG+5Z5JTzmmnfvbtjCO+BNK
	 Vdhqd5hTP59fBWjDhB5rXOYWrcgmUWt4sxWgQ/Rbm3XdP9SoqpJ3FwrJG9MGYurRE12Vm
	 QyEUvAJI4wyZYhOZzv/kL8XCbnkBzxWT3DYBH82mBtgIhm78uB8LDkdyZnjgvHq2YCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ESbeXsKc;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0506606A329
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 06:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0506606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ESbeXsKc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796105056;
	bh=5hoT0tawANfYNRlTToDt4wHxRnNxhy8CE3SjaWoNWYM=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=ESbeXsKcT5YpgZ5UdQ8BpW9BCGoLP+gPVig2Wh63wUyRjI1kFxHqv+749lfE14Z8F
	 XYwmiKFthYJw3q/VHoCUNh8cfpqaD1IPv3P7WyFlhReK34fkUfJ3XleBXhNk0b+NSl
	 ZnOLoifeL0hMh0oIiZDqj0RUmkXMCFTLC9fEFukM=
X-QQ-mid: zesmtpgz7t1796104937t7887791a
X-QQ-Originating-IP: HY6AGjaOpRgxUV1wLcG6UUuiVVDG9QaIzRCT/AWY5YQ=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:13 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16934920113742173125
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:38 +0000
Subject: [PATCH v4 5/5] MAINTAINERS: Add entry for SpacemiT timer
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-spacemit-soc-timer-v4-5-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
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
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=HBXEoPOHmDtFT3VPUP7j1kRQRFp1AgaVrioeO5rId9Q=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8SceNWfziFHedj3/+NKK58+qDVaEPpom8tuSv5S9T+
 hpgtUmto5SFQYyLQVZMkaX7Ac+2Ap8o2wKBQl+YOaxMIEMYuDgFYCLJxxn+2Vck3uGdfeX2Wt0y
 wfszN1ckXIrec0io8hDDK65FD4zvzmJk6LW6Yi0T3inhxhvMuYdhocOUvx+kj23/Wp6dbMmx8HY
 JLwA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NMmJpeSXIGQN2+STAnMsYH5y2AWRjm6chjQ8Nlg6EHREwh1oMT5iGJzs
	Dc56SRC/Rt884E32PLosGBbNHHmDXYil2FY00X2kyw2fwcKectr47P1BeAMa9rXWEEnGnSD
	I5WkFlIUCYG4y4RPW+65Q80PwB/i8DD/UzVBsRtoL3jW0z3SKthWZOVuyCb6OlUcoblHa8b
	NaePr00jzIK5zFUhe3KVxLgDA0E27uPZz8mJZM1Dc9bDWCoAKyYQvLGbyVbTL8aJLs/UhF7
	YptE9W1D60LcfH7vCUYvoXWC5kaq3VuJrHII+21zGfnC39AQ1ycNF90HxwRhkUv1N/MYhF0
	+XM75sJ6RVtx2XIxBbj57QAXXbOCroBASSKOmrgKSikZwTD7qkXfonIJZz+0MHR+lLu5SId
	hL810QcK4UlNx4XgiL0ENON03AJ/UjBgURzDT+ugTMgzl9K+dTa+CCW+bfTtSQ5BMFgd0kH
	jZNyvCGFmXB4Fln2H/l2qvpp6wyvxS0mkGKAs3LpnvGuVoeTPDYK2LZP797UMQTkKcN/QsI
	IGkg/jghyo6XTaObrK+oHQa1q4rQmMrc9SGAPXsf5I3UTzPEoruvDxWmS9Kyu4Svrrjty7Z
	VlywZkmqq35ifSbm/smWpdnzrDMCNepfdYSLdsvT77hgXfHnyTnxDxoIG1XFTDpw39TVWs4
	H5g9y4j8zTmXOyd1ZBvuPh4aY6JsKqp+Da806YH9bMBUJ1DlscwFJf5NxgjXOZBH783BnhA
	se2jbx7cmUsSzb2k5H2IiMkrVnHfQang8TG7eVE5gXqcgNy5WmJIbh2je6OzNJCTKk3E6mk
	ankcwCjr5nI4Zt20sFMBr+GJfaz5a2fvQLlRMBPbIM3fO01T4moPEn2JKH9IpvNUoUO8v5k
	2NYip856Ax1mJR2SqG3pVwgsSl0kOywfb6kSx6tffgmwX8m2rkEzaVQH9R18+cEQAS6KDEL
	rAznvfnfVE99RdNaGz7tXtgWXCHPXTmn5k5kSCZT534lP2Zp4woTuOqjDY9Ux9IX71LeIuV
	nZtbg1Dx5pouk6hWizu5iiz9mU6iF4HBnjcPNConKX6RmYXZNH1CKe5nty/D+c/Vqsjov05
	+81Lqfa9A3pITXCJ2qMJ1m/FTD/DD/sd/Td9M3Jj7VQ
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Add a maintainer entry for the SpacemiT K1/K3 timer binding and
clocksource driver.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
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

