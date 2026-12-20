Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765756;
	b=dhlUAEQ8woekc1bgqnYOqXynLj7AJ4VRAvn4MY9QIe6+SEyd113NOsuSulSbMzjwWADp
	 VIqCtIz9C3FTzWRmU7t+2TIVB/UjoOGirAy/gkgOgtVVXgFxZVyT6HX8GJ/X3utd0Z1fP
	 AHy3O7V3hF9E/6ZWlXTBJ3qcbk4oc/Hv+7jvmO5rSjnS6gvDiIW7Xw+PItiuiat24uZUL
	 duFNeKssJ+FhWDdLt0LqJ8iX7nraF9DnSPwZbt7GsIMVDor+WuJr8FVbPlLs1eanvTbTn
	 oW0obaFH3yv4pNERj1XuO55rLdmHoRWYuyBdFysRdAAF0DX/WdKI7C+Rr0nJfxKHbfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=ciOFYwr9KgYPUSKi9SChNJZj7sMCIkOYSb0JLpbiMa0=;
	b=oveWzzAAdaAfNzjtxUPpx6H2rFF4iD1vxEQzAJBTjyHdgQS4QoJgsWhXNa5edyPKpIeA
	 TQJpzG26MaiN0UtYkBpXqSSC+8FiiklV9r9MCipW/JuTdtOTMu1v0fUIpGTTnRfHn8xJI
	 kW8wPbuEpzMEo2ICna7svj5F1cKQZCS2825AvJoF3ZExcPy86HyrzKUa9KWyt4Rcqy0EW
	 9QHVWZJZlKofY+Xwh7krBCll7EQfgLVdDW/EAJvZyH0kXJz5VR0jn/ggwS3NZvMIEZjqj
	 RGV5HAAGn266WQs/rMGG1Qmy32WU4z7K3bP49nGN+aHfqdYxwgzEQMD5wfe05d0xZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GiOKtC+N;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C9D606A325
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C9D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GiOKtC+N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765756; x=1829301756;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ciOFYwr9KgYPUSKi9SChNJZj7sMCIkOYSb0JLpbiMa0=;
  b=GiOKtC+N584KR0QI1rD3Q0kJ8VbeRABiOyp+Vh4O8JcDRgrIWSguoxkd
   sqRi/YZ39nXETt9FRT8O1nvpJhglv+zvtLDiHOvtzfVfuZObgfr5V4Ftu
   UxZgK1AudfXZkB9QYmnO6pqPAGoTcMHcjyycb9fvsbsv8gy8f1Ol8uvtK
   9sQRpLDVZaW0vBHX97e10OJ1qAdL+PpT9rOirHvcOKwN2SrohTmM/3lt1
   gmw+eYNrs1yGKgi8DeV7vBFYeoEJZcshIEEzElpjyDK3La+0SAeGY/JjK
   MoPp/jT4lmJQUUIdKuD471dD2zt3xUJR4gZ6t4imzOL6Gvt/1CIu+HzU9
   w==;
X-CSE-ConnectionGUID: R3I+hqsqQVOdz27nSTAoXw==
X-CSE-MsgGUID: +QsTWP3TS4KI7AwLPVNjLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6884535"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6884535"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:22:35 -0800
X-CSE-ConnectionGUID: XB09xUpJSA+yhLBAPFTc2w==
X-CSE-MsgGUID: jlFHi/49Q9C/NhxV3oIUig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18179367"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:22:33 -0800
Date: Sun, 20 Dec 2026 13:22:30 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Imre =?iso-8859-1?Q?V=E1radi?= <varadi@v-m.hu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>, Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: Re: [RFC PATCH v3 1/2] serial: 8250: do not enable auto flow control
 when RTS/CTS are GPIOs
Message-ID: <aye6dj1XOkEB4HoO@ashevche-desk.local>
References: <20261219192433.98708-1-varadi@v-m.hu>
 <20261219192433.98708-2-varadi@v-m.hu>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219192433.98708-2-varadi@v-m.hu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 08:24:32PM +0100, Imre Váradi wrote:
> serial8250_set_afe() sets UART_MCR_AFE whenever CRTSCTS is requested on
> a port with UART_CAP_AFE. MCR-based auto flow control acts on the native
> RTS and CTS pins of the UART. Since commit 4a96895f74c9
> ("tty/serial/8250: use mctrl_gpio helpers") the modem control lines of a
> non-ACPI 8250 port can be GPIOs instead (rts-gpios, cts-gpios). The
> native pins are then usually unused or muxed to another function. If the
> native CTS input reads as inactive, hardware auto-CTS stops the
> transmitter even though the CTS GPIO is active.
> 
> Set UART_MCR_AFE only when neither RTS nor CTS is a GPIO, as
> omap_8250_set_termios() already does for its EFR-based auto flow
> control. With a GPIO line, flow control falls back to the software path
> of the serial core: uart_throttle() and uart_unthrottle() change RTS
> through set_mctrl(), which drives the RTS GPIO, and CTS changes reach
> uart_handle_cts_change() through the GPIO interrupt that mctrl_gpio sets
> up in enable_ms().

> The problem was reported by the Sashiko AI review of v2 of the next
> patch, which adds UART_CAP_AFE for XScale UARTs [1]. It was found by
> reading the code and has not been reproduced: I have no board that uses
> GPIOs for RTS/CTS on a port with UART_CAP_AFE, and no in-tree device
> tree does that for an XScale UART. The change was build-tested only.
> 
> [1] https://sashiko.dev/#/patchset/20261214133342.69714-1-varadi@v-m.hu?part=1
> 
> The change was analysed and prepared with the help of an AI coding
> assistant (Claude, Anthropic); the submitter reviewed the result.

All this goes to the comment block after '---' line below.

-- 
With Best Regards,
Andy Shevchenko


