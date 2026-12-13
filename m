Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184756;
	b=sIlLIElcQc0ZHzqUGH9WW5MVbYpDbfckeEEojEHW8JIWA833oB5ilCsjYe+a5w3Rovb7
	 DsdbFrPPEQHCytOR9nHJFqmXpoRpqBUyzOWyp5Lpf/dsLF0zK3A+nEaippITKKXSPw+CX
	 OMeNMDk+MPEvMKbk0LaGSFUkMIj5s+N951jH4WUUjuy6v6At6ArUPwWysfJ7py756AnJ0
	 alu454xeK6a17SvgCYtvivB96GbFnKzWm9sRGsiO/MnsqbGCTthx0Xtgcm1lOFJX8JyWu
	 TqSjhDFXAQCt/IsHHwxISayquESwowjgVhsalU2CbSk89QpOjQD57v3QwuAB4lBtDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184756;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=bnHY0Q2Hvo614w+w9d+2ti/3Y+k6yk6SPlLW5e5BPNmlbB1kvvqLmE+gij1tZTtxbhsv
	 YW4+GNTRyMT4fV58Cgx1p/00har6X2LhxtpKxkr6u3H3vMhQrSdCdRzBqLHLwlEQD14rq
	 9ZkDeb71ukNdu+Z6tPxb/qhlhw9CwzluWYIuR5oXTMX0e+CX0t374sZ46M9SzBcA/2NKd
	 PqK4SNAocERoeWjTVvxwUFxhdcYpw1j2BH3L9z0tt7Mgs9IbAZpX2XXpC92AEz4rwynP9
	 THEXMe/+HKaAwIgjuMK9CIUoIzdY3Tkes2dF74cffenWcnv+R906TB0uWidDv12lQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B91606A32D
	for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 17:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B91606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=IfU4hiA5MEwk4ZDlUTS738bGrbJt0p5OxdMDLw9l4/sLzJT5g4tn45aT9C41ann7P7pcVi
	+yxOtdq9nr8788g3y5YaG04JADMfz6eFqYPAHhJQPROU22aoIWntbP94iSrJSKGdvRgFC8
	VTj673oYMeZQe3tBEHJh/gABJ9x0dRQ=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-312-6U5HRNcXMuGOgZf43igV1g-1; Sun, 13 Dec 2026 17:59:13 +0000
X-MC-Unique: 6U5HRNcXMuGOgZf43igV1g-1
X-Mimecast-MFC-AGG-ID: 6U5HRNcXMuGOgZf43igV1g_1797184752
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso1336312f8f.3
        for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 09:59:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184752; x=1797789552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=GItF1xcmlgyXSQTSCt5a8SjanDzxXPASUbldy+QtPzAKQrSWyKLRz7XebqKVMaoGQS
         O18wxV1iOIeRlhnxx/MEc1dmBM8Ghz6S8XOSWHJlaf918yX/ovNErzizeWT/cb87k5UC
         0Z6JZmW7sv1WZlcbjIiMLH+r0F/4rhrLxbVeHOnSaiMOKQwXO3hVfe23u/DfDte73pYw
         R5lh5EJr0SFkKf4iqzKcwOBvDn3iiUk3PkFs4jcEDiX5H8Du8vpHewcc2polcCEbI1u/
         VNxsyt+UuiqXhYkmnNehDCTiGVDTDTdq8WKxqIqaJEHdwifS/jR/2+wV2af71FBksIhN
         pEkQ==
X-Forwarded-Encrypted: i=1; AL+hErEhS2qVA4sUpovOclkAi7r9QssyZjF+eLCsp2WnEO91WyFmCSrXR92zGpJ+baBIRCFzghXemPKybQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHxlfDEH//e22Gq+IqKa0nPC0N08E2oizXxqqGfJXCZb705y5ne
	yRshjomqjNWWrssIhV7qwVcbJXtS2RD0OdYIGHQjWly9q3+NN/kjl0dUWzpZODBktG5YSbFEMm4
	CMPr2Rqpdsi9sjdnWoORB5l2NOpPJQ5ddVJWuVeM2B8r96UdTmE3rX1RYrQiw
X-Gm-Gg: AZFdTZeUJfYAHDoYCGo6WNQeRT/XiopVXEZCEcn+e07NnMwUuLT6/L6W99ZnkKP31jd
	NCiZ3jlKFNR0n2Dgz++7999RH0hn3vqDhZgCnmWLzxY7CeDH4CX/8IqOkslwDasbIQsLPLabTOj
	qALlnsZ2H0CGhlfisZ/xh0p9tvwoN2X2nCkOUZ/s2bxXLKtPNRRAPQUWxMDv2TtCRYGKL2HCr2V
	b9/ECrF6DcDp+uPlHihBFKTMEqzelxf2ptZYhrW0nXzMpYNzWRwj53H9IiTlVUb70YDS8ZL9mkg
	JgkcIySXbiLjl9KvVQMrj4bVTLCyn6298nOsXcId96+YvJxn1P7lCtRJUd56nS619LZbiN55oon
	VUVIqux05jdmF6vEY1iiUi+5w/iCe4B7hBLGMW12sC8rSuTYGzgx2voM2o2QlxF6LZZVSG/Xq4G
	lPXiiC2IK140KHNE4IoUBkVzqL+O1QsKzIqo98TM9AKq5UNKd1ceiBEu4c2wYSqoShtDYTcLa5F
	qekeMctl7bax+Gues4ASoPIwTk7/U2i+siPva3BVbb3srTOFwoXkJG1
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274856f8f.37.1797184752232;
        Sun, 13 Dec 2026 09:59:12 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274841f8f.37.1797184751888;
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm3916838f8f.7.2026.12.13.09.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Message-ID: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
Date: Sun, 13 Dec 2026 18:59:09 +0100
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
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 22MiVkaMZYqkpw7WA7kyc5Uz_dqmFUJq7fEDdQaSxb0_1797184752
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +		thermal: thermal@d4018000 {
> +			compatible = "spacemit,k3-tsensor";
> +			reg = <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent = <&saplic>;
> +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +			clock-names = "core", "bus";

Cosmetic: the binding lists "interrupts" after the clocks, whereas the
dtsi places it before them. Aligning the property order would make
review easier.

-- 
Best regards,
Iker Pedrosa
