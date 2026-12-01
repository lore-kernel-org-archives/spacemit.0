Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148686;
	b=DDC52bia6ngla7YVH+77NOynm0ZGubiaNK7W0fvciiRp8zj/eAV0k10i5aI8HB9Zsjza
	 /qtv2c/iCe73qBx83RgdtSwl4eZ9RyhbntAELk1kvMBqXUCFuNAinskWX6Q/+GSzyCHHH
	 T6AdW4y29sDar6A3VPYjFo9l2vYq0gZ2b/uY2PQFvrmQpYDbUKshm23Tiug7IR19OrfQs
	 YPU7UeMNPqQcx3DOAkQNaKBrY64QSCQPBIEaF4Gorh6wbwAnSShJ8pumYcAywu3X9CT3z
	 B+o9JQxCVtbsXKD3tsqZk10xFrGk+eRQruggjjQvqigWk0H0GNRXpQj2rdNKxNGGCOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148686;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VOgBdeYGvFd2x02PXAylmydMXQ78dguMxEwbCxyVEOE=;
	b=2HbcAybfcTZ7YN146zkEUAjAnJ/vLlLroaW/ZUwica9d9wCN6tFx3kpNxBUg1Wup0TmR
	 +dg0JIWap255SXAFQm2vYvGrq6yjrJDFJejRuMlWxap79di8QNhEqgLrW1u+qmnCgM3K3
	 XLkG7+GU9y80Mkb0qYnW6pR1/cqyyok5VPTHEByr6XytsHbpldXCgNmwNfFUyMyp57sOb
	 ryaCD5nz5HVdJ+2MiJCVx02DBAjn//tJGeGiNWogkEtwrYiTP8g5akP1yHJuH0/elrqR/
	 Lte0STtqc3zq9ky3ZGS1CTQarRk7Z+cgPFpIKGIgdsKmRb4rZVfePtdrpvMP1swZP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=pt0gDB5Y;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB1B606A334
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 18:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=pt0gDB5Y
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id F14F020D1759;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id D2F0F20D1749;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr D2F0F20D1749
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148683;
	bh=VOgBdeYGvFd2x02PXAylmydMXQ78dguMxEwbCxyVEOE=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=pt0gDB5YGvLM35Y4jiuosr3CGZ3Mv20RcjBuzwXINQb/7DLSmtz804Wr2Btw9jvQ7
	 RNOOSSHrO101U4gLFN7Hornh+v/XbaZBICykfKLfkyZEsJhXcQPYFWSBTd6zs4OoVq
	 kfDZauR14gUqcJCUV0EuLJHDv98yJYPa3Vi+DQOP1WmEs4K7JGRYEChtoO6AsaOUcv
	 Ix/MmyN8vTKKZuiqCMczEPPP+EF4PIwu7g/zPyxc5CGMnon6o+0gTBH1BOLE6ciMex
	 ccl44xJEpUNxXBDP2Rjh6nms8BH/yAR/sHtoGit5ZdgjXNnJ3+P5zsDP9ek42rPuZ8
	 TFpKnTQwgZ3+g==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id tiW2L91zdQnh; Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 13CEF20D17E0;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Yixun Lan <dlan@kernel.org>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Long Wan <long.wan@linux.spacemit.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	Anand Moon <linux.amoon@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
Date: Tue,  1 Dec 2026 19:10:47 +0100
Message-ID: <20261201181104.1436476-5-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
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

Hi Yixun,

Tested v2 (on top of the tx delay v2 series) on a Banana Pi BPI-F3,
v7.4-rc5: no regression. The eMMC runs in HS400 enhanced strobe (1 GiB
direct read at 200 MB/s, 8.7k IOPS 4k random), the SD card in high
speed at 15.6 MB/s, and 5 unbind/bind cycles of the SD controller are
clean. The tuning paths are not exercised on this board (HS400ES needs
no tuning, and the SD card stays at 3.3 V). W=3D1 build is clean.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
