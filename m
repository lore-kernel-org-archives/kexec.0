Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3581C606A681
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 00:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tnvc6qrm;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s4makILL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=; b=Tnvc6qrmpj6mr+lC0SCEuf0U2X
	/P5e1+0hNJqWsVK7eIlVwoS6YxrVVVl8DjztOwlH796uT/PzBWwXhcYY6byASiztc6Afdh0/RAqzj
	OPrTuyMXYwkiRqgw3+HyH6KxQNSgU2qO66WKs2xsmDnAdq/jB+ipZdT7tqAuLPoewvnkL+5FIsVjn
	htyH+xkKEjvebCPkkJ2BmdGWe3Xmy7vK7nSVq1hLHbU3jJUY6OdQ7nhaRVCpVGry9VHaYHDzfWEK6
	/hPwZ3dKg4/YPhlHJFfJE7oeStVwyO0aYMuax00eLB1bgd0prG5a/WhtfvN/nFUn+az/LVtayZoD6
	/1IxgpRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSSR-0000000DaOe-386x;
	Thu, 10 Dec 2026 00:56:27 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSSP-0000000DaNz-1Pej
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 00:56:26 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b315dd057bso8215577b3.1
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 16:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864184; x=1797468984; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=s4makILLTsFVhnwXdN4n0W0eU7cK0kbJj3W8Nyhp2EQlN/31NpE0efkjGU0NhTSZ41
         9CBbzFjaYYDgEvb+c2vTzYjNeMMHTyOmNXA581ALNoYcnQWoxebjn3fW5wzgGD21Xvz9
         Hbr+4+GpULUUosD8G5Gp3BST7q/LLnQhRKIKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864184; x=1797468984;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=RNM6dkOPPatCULGlV7PLXymYHwD2zq0MYhmW5KUFx2pmfLmDpZydz5wZt4C7VjWl5k
         g2GRuJEHEHFXJt3BN+zCCy/iLHnZxTHCXTCAlufOH94CgijBDP8xdZv9HwlLSFfNGs8k
         FDw3XZzHsu392z0oQTKGlnafPtcWnCv54HtVGXI4Ud4IWxjc7xu2ACrpFndLMcAwoASn
         UK5XbxpXzygoit1cHJEdF7Ilwa33qYYYJynrnfog5PaGaYoPYT4mGImUucZ7R+goGhgy
         ANslgSp0VQoFA3blz9qjd2tMrWvhSkWu9jOL97hEdvMUW49YWQrptsOj7rNkPu9QXqbu
         yHpQ==
X-Forwarded-Encrypted: i=1; AL+hErH0t0m3zS2I/eOFrHlaKkrISTAvFJfcvTr42RsHqIrV9WTtUwsTqn0drqwOOWazyPuOSC1ACA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/oe9KTxkM0RNTHs56n76XrAfpfVE5tfqHFAD5YF97TsZKbfoeU
	Ol4vB3m/5uPVlUWaXmI3A0bYms3/P816ydjib3txrZxTthPKr5DIhhotUo9oLqV3i1A=
X-Gm-Gg: AZFdTZfgjDpyvSwRg5liYoaXRPAYoEierlJILdV16BAxV3GmYjauKKwnJYt94azCcv/
	3RIjvxMfdajY9v6LYuWRR7UWZezzgdt5sCikR9L1/loVcCgNzRkceyXF99srkzKXku3UrBz+RnF
	YkDKCe8pOok6if44pMuF6JM0rCx693wfe40MVhx5nRfFqYCjdS9i87x55KqmfdqRbJMch7LCkR1
	1IKhylD1G6kz++IVz95gvoHxXtQoYAlndJIiFKJRXFSVmqfzhpj/frf0cVVEzLuBrsdhxZNvzLF
	Vjc3wy50HM/5DJJyegj2UoCJUWmqhmIEKMogFjBq/DG3Ox0uy3ruicC+eSa7eyR55d9HMF6DdX2
	gj0hy4xnEFTL1pfCqXmctBshKJ6svN+muOWnN72uwgaVTLsAOR4en5EH8USapI/ALMJIbFs4ebi
	1yxlXqE722F7MFVzJnFpmI+LPP4b53GJ3OR+HaB6mGoFuSzaRV8j0FNZe1pA0S9plMi7KRp5ZEX
	EESP4Hcm47R+wWi+0UHgWsGbT1tfM3FkO/giogKYwMmBBO3a3w4NCvl5yfW8o/TckgMZSr6y1LU
	8smULPCbk5UxKlfFGfK60DSiq+tin1pIqguPI3VG6SCCrYc6MaalMvJYKmPMSriU5IzL2dckzYx
	jK/A1pr9h5Tq2/hfmW2nIsgsfXPNhnLeXI0JyFPcRBgwS9nx6zXhlhiUjqcLAo6xcuQuFcFkKdp
	xsqDwgSNb6Npni6XpQJu9ektUYwkAeoRZmk9YomZRQq5Vsg4M0itKdKvPwak7heeh29FON39aaM
	0SGhcFSjsQmJncbaO35
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr26230217b3.19.1796864183867;
        Wed, 09 Dec 2026 16:56:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17290467b3.17.2026.12.09.16.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:56:22 -0800 (PST)
Date: Wed, 09 Dec 2026 19:56:19 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
In-Reply-To: <axi45_JXhFJUebL6@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
 <axi45_JXhFJUebL6@fedora>
Message-ID: <axn4s516u5zYA5CI@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_165625_410628_CE5D2579 
X-CRM114-Status: GOOD (  10.13  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Baoquan He writes:
>Then it sounds like s390 isn't doing a right thing. crashkernel=x@y is
>supposed to be an expert command, means you know very clearly the memory
>layout and occupation of the current system, and you want to reserve the
>memory region exactly as you see. Rounding up will obviously break the
>semantics. Anyway, it's up to s390 dev.

Yeah, I'd also rather it failed than landed somewhere the admin explicitly
didn't ask for. For what it's worth powerpc does the same thing with
PAGE_SIZE in get_crash_base(), although at least it prints a warning there.

Originally for this series I just wanted the docs to match what happens
today, so I left both alone, but I agree this isn't really ideal.

Let me send a v4 that also gets those not to do that first, then, and then
we can update the docs.

Thanks!

Chris

