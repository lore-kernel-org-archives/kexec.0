Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5730C606A31F
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 13:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFUXZjrF;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=treemwEw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=; b=UFUXZjrFJjLH/LiKXC97iVyLTM
	pG3pb2RHFm9Rwp37F6PRst5Iub2VLqhabrMj+MQNZs5QUPX7ITBlkD0MyH6m8mFox2sAmyILQkUHQ
	YvHgFzm8Hq0O+64kuSFEzXOZ9jO81Toa6tRb+/0yDXZWTnDOHyjJ44ctSc7jD2Xbykr6hxWneSx5V
	mcqibd5dXXnvf/8X1cIJYsqVhDc3f8UnO/kmjJ1Vit4b4FuzoR51r1l7tt9nGrW3/xBjvvo77CbdS
	pEseY2YapYTlTTfjvmTkEfsrxql7VkF01yhN8Iq2yOTDbW8ioK5TjJRsCBOEOij1DL6rsQTESKhsB
	oZ+TtPCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc9-0000000429n-0PBi;
	Tue, 29 Dec 2026 13:51:45 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXc3-0000000427N-1DkH
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:40 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so43487515e9.0
        for <kexec@lists.infradead.org>; Tue, 29 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798552297; x=1799157097; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=treemwEwtENa75XO5De8PZKpyiixuVYxMketUumFL0QUzL4ZQ2naykL0wfwB4Y5xqR
         AqpswQUhumVHXpG1/WEyHGMTxoPp7c470wlcvndU67I//vz17zUqsAsY9a+Pj7nWKnu/
         71l2j2+lpCc7/pO1BQmHB1+kfcpdlivi8VgVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=LjfmcEfDen/IvM+mK9X6sLsx/sd7As7Hhbykz3b7EqbAef8RqYTizjaTiThK/bw++/
         c/uDvYygdk6LkGvPbTWH9RSWYDc0FmfXrQlxnJn2pWg2gRbwwUBzMrYQMVbgKboM8Ow3
         e/CAjVkvG52idMieBMSN/dMELwTRyiaNQ3IMuvfRndQFz0IA99PGCff8Fcr9iRQ1fVDf
         gPNtKy6bdidj5wO2YxSzbf5QVp1wLfACP1PeHKfZSfXCSe2S9iKqVbYZi5aSv5/FDR5S
         5fMhDP+YQjU97e02JuocgiIuXRdtcZezTYdvf2Pr3EA2l5ZZQA0MJiTJQ1K3oEB2/FOs
         87KA==
X-Forwarded-Encrypted: i=1; AL+hErGTC352o7HTv0bTbHTccSS+vuI7YM9usdY7YZR78oG5Lv6SCdXggCFD+s67RjEkesOlIkzHBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHdbgYENybgJqK1vuzRLIQ2+DnipHujx5YGgse4Xd+rYsbiqUpi
	uVSA5D7i94INyXydFpozWaiWQujtYMBiolKVzNrzrcFiusEoBbjjUU4ECKbOYbDt/IQ=
X-Gm-Gg: AZFdTZeJNsFFaPeFbUVk1Qi1GKSTS9+GRgu0ZW5z36MC68GedqPS/kGIX8tgKtY3iMh
	UQsmZGzlXEPJI0+hn05x1ptq6haFxs1Y40HNTvMFIp980KVcIJeqBqHScoK6nR9i97VLoXek6B7
	B8nGbIBPB75MnPpoRp9fRg8QFZWDP6EzuQ3yfl9tcJ2aCnjFDZewQEKsgmvJHDF16D6dfpQt+GH
	GBC4sJRmKmHBdf9qYHopiVRUUxMOnT7m9IrJRg7JsYDeCsM3hgoZp8UmC6Jkz1Op+h+R8nPimg5
	3lWsfnz8J83We7v5wZ44gkOfCkYd54fi10iqVImJ1slxUmznvuIvUE/pCWYwRQTZSsIPA6dI/MW
	ZcTvfB+UAIvCXZBEQQI+dvIhNthzRxq0aZLGRWQ8P0xbAjzpkziu1REk3yCYMQEjYSpCtoDm1yF
	lFjtLrH9S8q/WKZLaXgusU3hV9wfyHiZ4r44/PJh+NOImIuYZ0paWPraN49+B8HSgmwupoAucyX
	QFpKYQZTTWDdODD/o+JjhLVhzH3W+jOyQnnKp0s5/woGiIYz6zEIzy4GPPqowC2zrMnKu1x4k2I
	e8Gy0GujFJiwvxW6XDpsyAVxdgwCceSjqz+fCwRl7FqrFViNhjjG0+d36hWhG5c/MYFvYFRcb6h
	t1zfXepQeX4ubkRK0K6uSvc00UwUu06Ajx6W4DdzAQc1ShNNQdRUWgh3ckSz5U7izliCSph2JQw
	1sB3WTJT6iB4c4pX9Dv71bUZc5u/Yhn3FmnDih4v0WlSK1YVhqfK0EMlri9pNhWsIaKWG6J6UnR
	t5OPnm75+88w90Na963mvbXyjE5CVU=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr387484295e9.13.1798552296737;
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm660361385e9.12.2026.12.29.05.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Date: Tue, 29 Dec 2026 13:51:29 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec
 for parked CPUs
Message-ID: <azO64S3OI-mnSjC0@chrisdown.name>
References: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
 <20261228153516.79775-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228153516.79775-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055139_352079_3B264754 
X-CRM114-Status: UNSURE (   9.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

Damian Dinoiu writes:
>pads. Could you please give it another try with either
>-mbranch-protection=bti or CONFIG_ARM64_BTI_KERNEL disabled?

Yes, that works. Please could you use that in the next version? We enable
ARM64_BTI_KERNEL by default if the linker supports it so you're gonna need
it.

>The next kernel does tell them apart by the capabilities in the mailbox:
>it releases only a CPU that waits in its park loop with CAP_COOP.

That's not really correct. Every CPU gets CAP_COOP when it enters the park
loop, so that only says that the CPU can be released, but there's no
information about whether userspace wants it to be.

>I would still prefer to keep cooperative kexec as a release mechanism.

I would say that CPUs stay need to parked unless userspace asks for them to
be released.

I also would suggest syncing up (maybe you did already) with Pasha on his
liveupdate_cpu_preserve_arg plans.

Thanks,

Chris

