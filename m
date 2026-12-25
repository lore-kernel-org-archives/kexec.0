Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CA1606A31A
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 19:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DY9oS0hT;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ctuf3S/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=; b=DY9oS0hTru6Qty7N08SPKboW0c
	zZt4CJVJAzbli4wJcn8fJOYpVd3T0gqtwI6nzNjh0iildB3TY+j/iI+UHwq38dMAu33VyRVog/8dD
	6JVXbSPIogASJeBhFI5yDBTm6fn9Bvx/xJu2NQFF3tpZCaQncmRULA7kLG+GhE6CTt4GUXyFcoiju
	keeAjOGZXprc3J9oN0/OkzqOna6iLkjZuIiLAL4x3pvIF+2mpbOIETtLhQ2xUgc1qBZxhpImXfrNA
	M9FRkkH5d7YXu07ITyhV5OEJfjOXMcKlSMAj2W6jy+EPATesCar2AXGRCrKLLA5439T4PMIehDZD7
	HaRXWrig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAo0-0000000GhXc-0jnh;
	Fri, 25 Dec 2026 19:18:20 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAns-0000000GhWB-0Ks8
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 19:18:18 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so34781335e9.2
        for <kexec@lists.infradead.org>; Fri, 25 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226290; x=1798831090; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=ctuf3S/D2IWCSiRx71j1bv3Kg/nvsdTw+UV4QS59LxwjQshyKZi0erpIoWRM9P/eU3
         S1EHWdu82tKhXyBv7mzpiSPfx/VAh1y2Qbt6pm9tOSIBf3Y6GMFlFOHFVEiSysJOAY+g
         I/2NnAsTqkG+dKz18Wojtmred0B522ScwYPXc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226290; x=1798831090;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=kvwTJdbyxoNiRh3/aNVqrSb8NCXbjkzTCxEaau7zuXp7U9bjRV/p+Ad7kguN2GwgcM
         LJWaottQJR/LMzDnA0Uvn6Asdhkq2k4MjgOSjHpmhjWB0gJ52JPnjtS2WR5msXYa6oof
         7+YOn4emQZ5dYf28FjMv8rGF6Z1hsiQ+3WePTmCk+MmUFiVnOpyH/kGkUTyXq01E8+p8
         ngtevqAo6yGa/TnD/qJ4MbsxmAZACWTiGY30VwzU8ZP8No6SCwE08jrLj0BS2nvK7Sw0
         d6GvABTH+iGtlmG3jpJBlpxWr99w2vFhoXiSSp3RcLA78n3xPrI1zwngGZZPb1wRArXK
         OKwQ==
X-Forwarded-Encrypted: i=1; AL+hErFow+ZeI3WcVtREzKa+IfSCZn8dRKt8+FwvBiXHGDZiUmHj/xcFZ5NdRuQoeku7EqGvG38tsQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGNxan+6zCfrx3poAQ9rtriBCICG+cNhuPQ1/HeBSg7aNauOyAX
	VXTJQI4OJuuQXh8VruRnRfJGLEU48VjWD0+3SOXyWZecDXv6RzXiEmnqaEVOBxOkWyE=
X-Gm-Gg: AZFdTZcTp0W7Jo8aNsivNwb5umVP5MSpXfo9L+7M8in2ewHVqJZl5zb2EEEYWmaO6zT
	hR2MKTo1yQ5Rmhu4yA2q5tH41Usz+OPzHtYBbFVKoIyXmqjnnp0xPWMM6n/HW8vOJssje/sHOsC
	UPWLh6nAby8wLvanfbZtMwYD6MJJVZ82y9Oi3veOyFBKsT23Pu6snU531+crUEKlqXynl8TCLL6
	kR11qCVgK50qiVDFMNsqkeVmhoTbDc+NssokAPl8IdaVyh3Wpc0JQAogQDOVMc+kRgsfZh59gBA
	8jhIcelF/sLp14ULF5oD0V2UE/ilf8stCiguYbf6OjNCfxGJGyXk6q75PjTHj/12UXtzK+DnBLV
	GQSoGL0wJY564YTCWhF65ETI3neKq45HSAuX4V8SyrrTDK16a/gSu3768144WyLdMgT56gmTKTh
	2KgCwryqayCMspCsQH4R7MYRM4tgUTBxfQndE+Ipds8jlXxe5wdBMGhMNKfaUkNaNuUUaCDVbLS
	lgdjeXAKzLBGUC/Udzh0DkVxl2c2UWcMKbfjmDLwOFgPxP4uzGJePLC9DzJKCf7Or+9Xim8+SOP
	DseDGLnf5rGq8uIxUr+ilBOqJwwTpRyCIelU/7vqz21RdBEERiz2UzzbKXMDs3xSsCl6F/G7MjL
	2cQ9UpW78ihA7P4Tx8bihqOV6o85esn9NQNWB8oLQivz9MRT1HHiLArBCAdKaZQWi6g+1eOr86R
	MaGma7HBwfakZZGVP0YJZEaWR5ZoWx5+ilWc+EN3Sawo9nAjzfy+39W1vmd2E5uOYsbVZv8q0jA
	GRNS3X+
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr149024795e9.18.1798226290004;
        Fri, 25 Dec 2026 11:18:10 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm263221075e9.0.2026.12.25.11.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:09 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:07 +0000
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
Message-ID: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_111813_794699_8226A77D 
X-CRM114-Status: UNSURE (   9.32  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

I think the general approach is right. But I do have concerns about that
every CPU parked without a workload is now taken back at boot.

Also this oopses at boot with BTI:

    Internal error: Oops - BTI: 0000000036000002 [#1]  SMP
    pc : cpu_preserve_early_init+0x0/0x124

Damian Dinoiu writes:
>This RFC presents cooperative kexec as a release mechanism, but it can
>also be packaged as a workload. The incoming kernel would then look for
>the CPUs that run the cooperative workload and release only those at
>boot. Cooperative kexec can also release the CPUs of other workloads,

I'd do that. With this design the next kernel can't tell a CPU that is
waiting for it from one that was parked for something other reason, and
userspace cannot signal anything either :-) That seems bad.

Thanks,

Chris

