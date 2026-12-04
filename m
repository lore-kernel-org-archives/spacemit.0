Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358228;
	b=VDOMEg42rxe5cN4d27O5gylWfd19I0mNB2Ef/Ra98Pf4pPzn2RKD/E/usCUXfBvoi34d
	 Vuu4QLdqvpCKTbRc/5ymbr4P13agQ7NchvyIf85wGA/LtuvabxjKAHZGCyLPuvM1HKit6
	 JiNOsRxdY1fmO7TjetGkZC44zrgs3jP/HKiIts9nOeHE/V80elpYxj4b6jO67UEGfV64k
	 6H0K51OLffLmZEYBlZD6G5AmtPoNDN0q5UBjP4641oMgC3V7/WWatdYgl/sRVhRUrjDOt
	 sh/pRPq2Ft8ZvuO19totorchYxEPLUWexsRI5j1iqsx+xF1DLxLSIxLkxdprRNpM6gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358228;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:To:From:
	 Content-Transfer-Encoding:References:Cc:Mime-Version:In-Reply-To:
	 X-Mailer:Content-Type:Received:Subject:Date:Message-Id:
	 X-Lms-Return-Path;
	bh=IcBG7sVgix9Aew2bFhL+3y/psEMeasUxyjyNUDAijck=;
	b=MNGXfTt6BbL2kdywco0nDqURby1lqmes1Tx02WW+GSBcpSY0Sy4rHnfxIldFerK9U0oD
	 X/3pNp8Km0GLyNYcHQNyKqizoCvBAPStqdsyCdfLd3rEFqv/X7zihcOV4dDqZ7APs/6Zg
	 yIKO56m0vHJ4RpK6VX+ZZp4TNRfcZwkvauKYR4fSXU5jDE+bB7PyMWedTnSF/mcFV8zZP
	 3fRnXQskDFxwm57KWUdaMORJLA8lIhKYxafQBfgScNb6fKAYmfvCGl0is3KGFdiJv/mv9
	 8vXFfRsOfGWL51Bbxzl6IUvYr8wgy6r2kiLeQcvBXS7eK7VqMoBhkhactyxDDpaqsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=kj6wHnL2;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937B8606A335
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 04:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937B8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=kj6wHnL2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358218;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IcBG7sVgix9Aew2bFhL+3y/psEMeasUxyjyNUDAijck=;
 b=kj6wHnL2IpUxzYfryly+audnnbl0KujIvChyFC7LkL21ycUHrxVauQMMTDELu6i7E78p5J
 fMmrGiNFPxXrlCio557uPfx43Ey9eyuosa1V3SfLE78aUQpl/sT2z2rGWK0nUZ6DtwfAvy
 W3eagwgCLBAVe6Q5R4lQtBMib2eRcBHrGTz0RUr9MebGdMGi9KpGCxswuScIw6kEMQaCTi
 TACDrNxMla4OOwjSWIuWUwGR98IhaWBqZueMvvN3au7qtFVDJjADi3GMZtOn/lx0Ugi9ff
 ew/Ryln0zmoizVc7xjnikrgb9w/dx4/M4LEUCe6hjmrXKioHi9sivPOpiziH9g==
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
To: "Conor Dooley" <conor@kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-2-yang.wang@deepcomputing.io>  <20261118-backdrop-scrap-1bee34e06336@spud> <av4iWQb33bya48G1@aurel32.net>  <20261119090553.1886090-1-yang.wang@deepcomputing.io>  <20261119-defy-stumbling-72b230220a49@spud>  <20261119-celibacy-parole-87117f5578a9@spud>
Cc: "Aurelien Jarno" <aurelien@aurel32.net>, "Yixun Lan" <dlan@kernel.org>, 
	"Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<linux-spi@vger.kernel.org>, <broonie@kernel.org>, 
	<yh_chung@aspeedtech.co>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261119-celibacy-parole-87117f5578a9@spud>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset=UTF-8
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:35 +0800
Subject: Re: [PATCH 1/9] dt-bindings: bus: Add SpacemiT K3 eSPI controller
Date: Fri,  4 Dec 2026 12:23:28 +0800
Message-Id: <20261204042328.2985592-1-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b124048+c038be+lists.linux.dev+yang.wang@deepcomputing.io>

Hi Conor and Aur=C3=A9lien,



Thank you for clarifying the terminology and for pointing me to the

Aspeed series. I reviewed it alongside the AMD host RFC. The Aspeed

work covers the BMC side. On K3 the host needs a CPU-mapped Peripheral

Channel window for EC commands and a way to recover the link. The v2

binding names the Intel eSPI protocol explicitly. I'd welcome your

thoughts on which host-side pieces could be shared.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
