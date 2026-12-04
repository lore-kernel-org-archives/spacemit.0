Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358213;
	b=UT4WDSCo0hHXLmAEP4mI+dq3I4NctV6ZKNd9poL8EoAJfaeSGfbe4Urgh1xeGR3oAFTa
	 EBG6k0+G9c73BzpHPf0zwtjWPvuqFbx0+/c01EXPswfYJVNPKgUY5llLd53i2j9I95BHG
	 2zU3mk+uO7idoMtQSH9UcfW6T5WJfumDXT2uL2zldHxv600PnhFXXeveLI3nY6N3SXMuM
	 iRx/wdaBLALe7eSNjGMA7dFbpmNzBimvLIjd1EbfbCL93MQqGqty81rILTEvYE0X4l2lH
	 Id3c17gaCWTbGcX66JUIMEcbvrehuD8J0JeHAXvbz23GxqBTStYRTsd603Fv5YGBbFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358213;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Received:X-Lms-Return-Path:
	 Date:X-Mailer:To:Subject:X-Original-From:Cc:Message-Id:References:
	 In-Reply-To:Content-Transfer-Encoding:Content-Type:From;
	bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
	b=E+iKefnGYk6pJiBEy9FucBqhSs81I1TWHqfCed+mLtneo8/wUEuLMSUMEttdt/sN6jVM
	 DbnZj6aUl1LY9sXVi3t+fM7cjnFUeixhEVrMMkUay5vwquWHTNpxc2gw/aU21r+VYOy9m
	 Kns6gv9zvTAd7DKwhZz8Kh4YuBfeNBpTjTOHkBd890TlTjZ2cqA+4Nor6gxnG5NBn76CM
	 qERoQeZP2USY+VeDR5rSE1aSVy+qlfRYU3uRbJVHh/WuCEPvm8312P7fiX0G1CzoGdQmS
	 AKcHR6CU2feX3MUjSTr49Lx+zcUCr3CQcof1vlRTNYN1LNk2HG9OPrKJP7YG3XvmLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360BC606A32C
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 04:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360BC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=il2v845L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358209;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=w8crNqIRKtvoENmIsPMHyz3Ar6l9h6sDiBjjG5W6cqQ=;
 b=il2v845LpjUcDHkrJ0fRuXf+IPiNNSjT617KHxl9xcDp1OMU7K81Uy3UhtxA6FeOuCNQBo
 mxTav+ljfEA6VH+iiPYOG2d3ROS3FUVVLCmrJ2ReqvcDtGDuRqXdWCZkPThERgzKtQXgiq
 fSO4HX6Qu5YvUGRHpU5MC+lqObKnDJpCfKIxLeaslo/Xo0NiMkpT7RjO3lUpm55XfDhKvc
 EDsvxFmT6onEBBfnF0+ZKlO+L6rEgCey++/282enUiR1jPUbw7ba+wS8vSbxD2YCK93uhq
 dp0PbwGSwZFCR2DcHfq44/HTZV++ROA+1i4dC6h/KvW1hKRMzwCAS6ALdEo1YQ==
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:26 +0800
X-Lms-Return-Path: <lba+26b12403f+ccd41e+lists.linux.dev+yang.wang@deepcomputing.io>
Date: Fri,  4 Dec 2026 12:23:18 +0800
X-Mailer: git-send-email 2.43.0
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH 2/9] dt-bindings: embedded-controller: Add SpacemiT K3 EC window
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Message-Id: <20261204042318.2985551-1-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-3-yang.wang@deepcomputing.io>  <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
In-Reply-To: <DN8EMGRBM0PU.1S1QH1UEKO0O7@linux.spacemit.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
From: "Wang Yang" <yang.wang@deepcomputing.io>

Hi Troy,



Thank you for catching the binding order and for asking about

savedefconfig. In v2, patch 5 adds the EC binding before patch 6

references it from the controller binding. I also used savedefconfig to

order the five entries in patch 13 and checked that the resulting

.config was byte-identical.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
