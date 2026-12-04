Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390854;
	b=Fplj7d2PfoQuuVNfZV/f2OmfOsWGrmHesYmZsOJRXUn+PXzoELrs0Ac28v6DdfdlYHw5
	 InPXcsvn9ZlTYWVkOVoIvJnggFh2lBWFOqMk/K7CQbYp34A3IkYeypLyzf9BMwIQxIott
	 LYVl+9o62W/SdENpgMembkV0FTyyx4M3xzHIA+1qqWKDepE0BlaF38/8CibgkcNke1zFI
	 5PqqyTeKgvXOLsZGJhtqFz2v+qMhMM+eR0ikJtKFsegRTvSmYZdVJ0zHvBwU4NOiUVZvp
	 OFnXjlo8NBf9Lct7uSNSqa38wUOqYJOKuPARYdXFDuhF3uSlXxenmRDEG8sjhYXljFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390854;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:To:
	 Subject:References:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=M0zz/x8u4uJgYKupFZ36VXjN0ZYho4Bal3dd+6hat4ehsfTTt9SQ+jwHLzmhJx5A2g3e
	 UlLf4imboJcY1GyipI7CnL8N80+apsx85cWqLM67meqilMCZmQrNWKemNtjrBZ6sGpd7Y
	 o85fZwcCiwWIw7Gj6DZmiB4AZpvoku9j56so1XTxmUlGOr10lGSu0AC9lPya+tVNZ+rek
	 +PyJimjxXOH/+uhXVPmdVq+dcCdXoroQphi/PnCOlIq5OTRS9//d5QGfbBRfuaqSPY0FS
	 /wphqPEY2kzgsKkSMp40J7I/CbzaQZ/+i9lOo4B7CSCXnuu2hLdGO+z3loMpoILjoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DoPzDIZf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F04D606A32D
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 13:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F04D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DoPzDIZf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796390853;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=DoPzDIZfnp3p4PrcBp26mmbdHcEFFFg+6dycxb3K/c1wqeBo4HwYFGd7ghRNCLpEICxcVC
	hKNY3pfhUTp/1gPexwttqNxfL0/Dpw5HvtHms6cftDvGkC5OPQSzZBk+4CCredmWKY0gIX
	etFg/lhyM87ayX2Pr5xO+rUJm9D+aWY=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-145-JvCrRwmxMV2HZRgJt8zjLA-1; Fri, 4 Dec 2026 13:27:31 +0000
X-MC-Unique: JvCrRwmxMV2HZRgJt8zjLA-1
X-Mimecast-MFC-AGG-ID: JvCrRwmxMV2HZRgJt8zjLA_1796390850
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so9375725e9.2
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 05:27:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390850; x=1796995650;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=Jzl6Y5gFYqghXojzvORbn09JXHKmHoRA9rU4ojs+TK9tafqDIBhzoHnexSvIRU7wC2
         LApSyF+LCt3tPb7a2CuRVC9swSzwOpXWGsi/lYee2AWsi7J1uqqmrsxqkNJJUICn2cqT
         SlaGLcX5/qJnOkWNZxtRiM9NvdSs8QeNgRPNIOeiv+H6r7XnvT8pELCEuc9AOJ/sA+O+
         3kkbwiCGNAfBamr2Bc8YI8GlPGX9d3q8ufZjyFlPu9ulP9dhyb6dH+Lus2BIZVh3kQCh
         ILejvz6IKZ6+2zC8QEiimiQoKH30pO7AkYWiXzKdlJ8X/dpJHJwDoc2QIX4yCIjIamwt
         mMFg==
X-Forwarded-Encrypted: i=1; AL+hErGafLFoYZ3RAq+lsf9ByJmbgQ9dXJNQ3CudeLgrzIQ1ji7Q+YZmwA4sfpKt1ciLQ5oWzm7WYY3fJw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+DObi0Qr1oKhJjUQ0XqKV45hdLup+hovtys7K8k4lNxo6viAHk
	QzahL9mVE5p9IwH0bZ58Biz19IHFxWtAVfj5FmB7AwmucQrSgnZrJEbCM3V2NfqhKC0e9NvheuJ
	NWGX5rW8ZNU/jiNTbLw+MZ7YmHz31Mdt2IpALuugBUxx64IjMt7WHS4/QqchM
X-Gm-Gg: AZFdTZe8D1cbkIC55oAlFE9IOBpe673WJh0nRYKJ7aIU1/LwTYCny6Yz4ZVGFHcQslC
	+3w8yP914rqY1TIb4YYHgqW6/hHvTrVYeWQE0hDqmzPXIkMV8U7UCNnK1zvZKyfevuc7j0q/PoE
	ptvLLREz8LOJmeXDOHmDCMf0tey8r0HyAoU3mXA2Pjtfa0YaX1V571Ju2NXhvHO7kgifXqRs9Xk
	G9aiOvH3tc7imcvxuz70taSn+Ru3+3Kd9aco1tt4rIWS0TSVfeIzDjLVWgb6mlC1TrG72hSZUXj
	gw76VgvLsQbQaI/2MhriqeCH7UxpLM74UlSBFy5emj2b81D+fjjF546TkOviJKOK/ju9Xi4EonK
	9a3Fz5UcHt+4Yeo/BW7p6nnpxjRqFTWcxvcNY18Plb/bXpMaFA2WbYE8ZYr89g/XI4+dhwh4S2V
	DLM4O7YEGzobiV+MGgL6EBcmQ2m29wvJ4Jsv/MoyiX2VPHAvo9s+CGNANAujRTTJHdp861iFFnj
	9rcpnB72vRtjYhU9vuEEj93u1z2PHLXUrNkouu06AnR6KGf/JSobw==
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30318445e9.23.1796390850551;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30317965e9.23.1796390850155;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5617290f8f.29.2026.12.04.05.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:27:29 -0800 (PST)
Message-ID: <2d47882e-8139-4b4e-a0a1-cec3ea949b3b@redhat.com>
Date: Fri, 4 Dec 2026 14:27:28 +0100
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ipedrosa@redhat.com
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, me@ziyao.cc, aurelien@aurel32.net,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
 <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
In-Reply-To: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LNpeO9jMBCgRvEE9ncy_oOfNG8YVk0YlUKcvyG7i7NA_1796390850
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 12/4/26 1:38 PM, Jiayu Du <duge1256@gmail.com> wrote:
> In the meantime, I'd be happy to send the current patches as an RFC,
> with that open question noted, so you can test them alongside the
> eFuse series. It would be great to work on this together.

Sounds great! An RFC works well for me, and please CC me when you post
it. I'll test it on the K3 Pico-ITX alongside the eFuse series and
share the results on the thread.

Thanks for the pointer to the downstream driver and the CFG bits
question as well. I'll take a look at that in the meantime.
