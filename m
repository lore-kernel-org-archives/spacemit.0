Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184216;
	b=FtDv9I/4WUONS9uIuJNdOaBD1yOWObss2D2yP2p3mWzkj0bozQmC/BJeH9idVEyy636d
	 REn/k6oX38q4uG/Wv/LfwqD67Q6safOAznytxjCnTJWFDI/j8EoAjZNHh56m7xQDcLYMC
	 RQe9x8j6qR4RJ5GhiV5vhTlWpGigFdDc74LIt0G1dF0zTlbgeowIJmcrnQtFiK7UIMpyp
	 U67dUF7AEyu2bUjM/Gc012SHkNuzYEPtvSvzPXqYep67wXTimNymNHDC+du09A2R94b69
	 6jiOAAA8MDbkDYhYmxYQ2IyZVSZprVDgfmh2aJH3wUmyrIorvSAbiLhtJgrAQPO8QLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184216;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=NKyhHP3kaia2Zzn4LjXUwrTz2ES99n3bShXuDTVKxKtq7XJqtXNLQllmj42apVmCYJFj
	 PQrS8CzV+VGK1PlBhDGm9H+IxjMlqnH7X7HznmlmnkqLClJ8nyKP2EeI+BYh2iz2yhG7G
	 hAixwZ8RWr1Um2Xy0GbczMVW1G0wERJKW+utgK+iPGa1nwEZ8VJ8PZrWXNPK3EkbyoxcB
	 C3DqlxJ2tZCgWpgFYFHyRmB+mipXhw+2AGS4EDAgRVR5FSHfhSxdbzvzsb8T2p+O5L4+N
	 BMYKHV+i23p8fCStJj1Ub5ziBUg0G4jm9TktibVdTY6SHg4X63gFrb5YyUKv7oBR0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XvPjZo/l";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5121B606A329
	for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 17:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5121B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvPjZo/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
	b=XvPjZo/lllWMe27VU177tjej3YpOFA2CCDBO32kNiD2QxRVOP9ayTAT/S/ZHDfPscXGqKQ
	BPcjMY727qqdwjjvghEqoswtzfWt1+2TwVrvb9YkCrIkHgpCzQ6lOXx7C4wNhBpSZO87Eb
	O1hRN7Tf3DojvmaJHtmEkvuscMvrBo8=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-434-73Uuj1yLOcO8UtdTvhTFyw-1; Sun, 13 Dec 2026 17:50:13 +0000
X-MC-Unique: 73Uuj1yLOcO8UtdTvhTFyw-1
X-Mimecast-MFC-AGG-ID: 73Uuj1yLOcO8UtdTvhTFyw_1797184212
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso22703535e9.1
        for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 09:50:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184212; x=1797789012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpb2qvD9/fZ8l2ry7DENXwv3H8iRa4Tkbjl0cxff68w=;
        b=jc/2+lvo5WAEmJASIMmK8z5q5he0oqeU1LE95MeLpQpgxQ9dbUI+hFVhKsV9NZwurT
         275E32SYKsPQKDmrhIxPeOUtVNqb3GZay9QD661MTwKrXuP2Dx+YRMPavjj+GJCAL4Ah
         4V0ykULN9qkX41WEQrSv8XryzvVN2IQMctQz4qug1c0A3sovX2fqkReX7sXC0w7+11Z5
         8LniiMDN3lfSw7QtTS4H1yjJMcXpRBZBNzKB3WJX1IviHqGn32286dCdqma13TFwqJVD
         5ssloHUsR17BPlEuF3ZUpHMm/JupYEzhA4LghDfiZstROBypqzeEqt9sGqSI92RP2bGM
         SF7g==
X-Forwarded-Encrypted: i=1; AL+hErH/q1g+Ks19XExQMrxz6bmev69haw0vcrNNKqslu/qbpcR9Zqg/3sPwrboqka6QDXdy+eMDkpCh+A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/g/QqmHDbGM4Lbtf+U10rZy7sSactsPCOWRMZjwx6D40k5JRzp
	naznGjeezXxrPS5t27FIXPU+MAnQSlHpcJf5zQAyKDgpI4XHPtgce8sQ6e3TRafrDZYsmqnxsrl
	zUVAM1M/Z3n5q9PU61hZb/eB9AnLAZXq/EbD4DakVLCDTXRiDZaPn4upo0jcnEv2i6hI7z388+Q
	==
X-Gm-Gg: AZFdTZdXvhalMGVyS21rUl+8TtjuXe3llnxpdYwy1JTgzwAQ/LyFClQ3pE07XylNLzv
	W82AGsyN1X67u7Ahf7DaN4uUB/yBDuqVp2TZLM8odsXiqB1UEzpqTSs8Fc/fD9tr4sf6XXDpFBB
	Q+bbsBsoX/ePWHlkYnd+1oAyKgnUjRI8fEkxQsTMn64EqZDAjdPlMsVpEEQNYRve76W9GiJ9v/F
	cMsm1FvhnuGJ6m3mO2O6OJ9zgzKcfn/qNSOSAdaRCvmqUhYwCZEA78hWoTopk5/7dURiTfc8oR1
	qR/oPvUB0NMYn7V0nB8auvCSjWrzigcM7+B/qsNgTEmTrTxFFKKhMOV+3JaXqE6xqbxYFATi/y8
	LgM22cx1fL6sHHojpdYBM0RKfEl6mdXhUdxbTFKaGoIDpHvzDp5vIxke7xG8iTp7p5wH2AiKtxC
	4R+068u5BAyaV/yoULIrCcgqOwZfKOPz6AznrPadEV1Tbf2+GarHAf7Myw9Y18su3nICH7yR21C
	3MHvAgPb//w5no2qtnwcXQby7S+sLceu8oGfXk1ZUUFYg9jk9mmOBOw
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67644195e9.11.1797184212296;
        Sun, 13 Dec 2026 09:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr67643765e9.11.1797184211948;
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm209612775e9.9.2026.12.13.09.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:50:11 -0800 (PST)
Message-ID: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
Date: Sun, 13 Dec 2026 18:50:08 +0100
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
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org,
 alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com,
 devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu,
 srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev,
 krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org,
 palmer@dabbelt.com, troy.mitchell@linux.spacemit.com,
 p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8U3ebDgPVeIH77pkYcpSioE9_NmmsmTeDge1cjZ4J1Y_1797184212
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - nvmem-cells
> +  - nvmem-cell-names
> +  - "#thermal-sensor-cells"

There is a bit of a mismatch across the series regarding interrupt
handling: the binding marks "interrupts" as required and the dtsi wires
up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
text explicitly notes that threshold interrupts are not supported.

Could you clarify the intended approach here? If hardware threshold
interrupts are only planned for the future (or not going to be used),
"interrupts" should probably be dropped from the required list or left
as an optional property if the hardware line is genuinely present and
you want to describe the hardware completely in the DT.

-- 
Best regards,
Iker Pedrosa
