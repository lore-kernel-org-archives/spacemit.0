Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=76.223.177.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994023;
	b=dlcKArb6bdXszH050WWsfXOR2Z21dhUPiE8qWJiV/j5zMCmdWUvpzUEtFs55TdGJa1dZ
	 I9n3x3vFKx3tsnewgvpaxjKf4BMBgkBQicoCX9uPFDeXNB2jzbqypMHY5MBDp3A/qFcgX
	 RpHQfQ8eGrDvUekqZBfZR9npInbbvJyG+kl3x4f6HDqnEoB4qyTDiDaFEsJqVqA13PjND
	 HFN5ymwAudA5TWgPC1hEJHoDioWedsLiMLTf7W4Xce9hD46mwwTuHutw+9vzbX9bHLr2y
	 KRRpSnGhD/Pn5FRiIQB7sHCUtV2bMlWdWOYtCY1QHYLF4CET/XshovM6TJBv59yK9xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994023;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=dNu7gBP8k0+zayCv5iTY+hMng5VXI9ag4GZg5cxNZVU=;
	b=gzKc0/KMtt+Sq3xQYWD+Y2QN3h2TDClOp55T9WnrV1vDgJxyUO1m44WnXv6N8xJSy0+t
	 J5gGamplUBiLX4XCcUFt8HN30tU5T+l4qmjRfuU5r7dgfDjrcjclE3FPYxujyUqeZ7tyn
	 YjYXzFHYOmzVhEVNsC0hK5aft7JRW5Tw7ODPqtKaabeNem94ENCnGAFSmMySworJuegwe
	 IZ7oBtTUg9NjwqBCgv6LUfjTrBKr7udqo0BXxLs2vbgHimxWw1NVVcujcaCOKrCx0SFOJ
	 3hChDc20NUn7+qs98SvR5hPmA19/uuVGSNgg5sHFgoOz3TXOltIircFY8T67f77A31g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailserve.com;
	spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com;
	dkim=pass header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=eHYPbwlq;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=X8cnGYa2;
	arc=none smtp.remote-ip=76.223.177.17
Received: from c177-17.smtp-out.ap-northeast-2.amazonses.com (c177-17.smtp-out.ap-northeast-2.amazonses.com [76.223.177.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE1B606A325
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 13:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE1B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailserve.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=eHYPbwlq;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=X8cnGYa2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796994021;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=dNu7gBP8k0+zayCv5iTY+hMng5VXI9ag4GZg5cxNZVU=;
	b=eHYPbwlq+B3COUbrhR/HyfawB26aO0glp7AwMqZJ92Wy//mf3jxhjZxt+074vwTC
	tBVUJzfTyX2rMve9FxS2/qJKkSVKCADwGo693K3PqDbqMYE/axvquo220UMMWDVNADG
	bbRw73dZ4SNIYBkNEoI9wgPGvEoSz6pXGP9mvcXSv0BkPgBLwROvYaZL+8r419MRYH5
	FNGhC1RK9VZOFF3rX0chiaIYDxrbgQ6Sg1jDabOVlzJ0L+C/BUaAhE8SIUL5PedCCDZ
	Z+i5S4QkVWu6qu9f2V+HwReCzrxdvFNaXquzmcR1VKMy+KXTiFq4L+Ynam/Y30dQMxL
	Vyea1cpcDw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796994021;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=dNu7gBP8k0+zayCv5iTY+hMng5VXI9ag4GZg5cxNZVU=;
	b=X8cnGYa2FYeyYvdNTPTVfufHsCyFsC1QherOSC7SxDj1D5UMxBqoJI2qR0/Q/lOK
	YOjzg5bicAxOagF5XvgBFYmg3n+6PSC6mqF/GCQSrfGTcY8WFjzL8jUczvt37t37VGV
	KTirTuoiSDIfhiP4P6st+uGm7hMm/FOe+Ej1E+8Y=
From: AWS Support Team <no-reply@chinamailserve.com>
To: spacemit@lists.linux.dev
Subject: =?UTF-8?Q?Important_notice:_your_AWS_?=
 =?UTF-8?Q?account_will_be_suspended=E2=80=8B=E2=80=8B?=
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
Message-ID: <010c01a26530b9b5-562a493c-97b7-4ce5-a673-e521075761f6-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 13:00:21 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.17

Dear customer,

We need to verify the payment information on your AWS account. Accounts tha=
t cannot be verified are placed on hold and suspended from 19 December 2026=
.

Please sign in to the AWS Management Console to confirm your account status=
 and avoid interruption.

Kind regards,
AWS Support Team

https://us-east-2-account-status-a664.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8B=E2=80=8B
