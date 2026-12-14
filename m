Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B1F606A686
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YDFRgavW;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=H+tTEJIz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=; b=YDFRgavW053/TTIFu4hElI8r+7
	rRdUeG48ed3ycXFUEl9xmcdVscl5XeMmyhr9G/jIQfhpVe1y3+kVLra/cBL84xUqIxbZYxNEwsbkw
	BIwXLTnpPvxkF8ucF4GDmEzuyFpoLtCHi8s/YdtkMVtfYq4sVhGE+4CMhYL2i+XIrXfAMmCUGuIF9
	MJoIL77YwUI+TdcHSeNPxrD0oCWRu2gAvNgLZcj/K/zBa20fjlsSw3Tz43NDfAZ9/lJc0/go3SrrU
	z1vParsVdmEvoLwpK+PXaFCzVH6bDzjGg1pOnHaHeRIW4qZi4p1KKNy9BucZWIExRMtLY51B10VDC
	QpexMoKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd18B-00000006d8B-3xEX;
	Mon, 14 Dec 2026 08:09:59 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd188-00000006d59-1cZ4
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:09:58 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso5585435e9.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 00:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797235794; x=1797840594; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=;
        b=H+tTEJIzP4kemHlQFJk8hFpivCy1qLrtaHSkv2Wt+QLXuk0W+H65g6n3EnHcP851Sj
         VtQTcI7Ue9MfYh5Vft886BAHhoNKHkzEvBXMldy2Sf/WkjuAnciarhJX+2vum3ryg436
         iTFt8/nONIX7tqpn26nWIkE7pfGT9KnRjqzko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235794; x=1797840594;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFJhdRJu/ITPVnaoU7vIYyVI9sOEbSCZwdliuBgalcw=;
        b=g3IXrDQZS7d81tDesqEXWa/sU8oYHJVY7fR4VkGvqYWfrXGFyb2wYaWpSSKwdCEp/f
         vc8rZJfGRinEaRyeOAuaU1pCxgHXmuB6nDd5oUl+qa1lhDlilLMT5kjgHaNmnFC5XuPS
         nYs7soudiSJJpXcLA5GY7rxgEsrxP8LTteuyB4KeopAfvcoi89xkaxbziMtVH4oJxTfj
         r4klPtmMLZj5zf8w1/5gI/z59KRvK+WWc6p9PZEDnyD03ODGNz3Dfm7OZZUEiKOy+MXz
         XV4OkYlzUK9jQPDXPeCEQyIhdb4gWnRKvEeFKjmh3hrW8H83wYd44T15z7lVTK8ZZYC8
         I7vQ==
X-Forwarded-Encrypted: i=1; AL+hErFoeLWBpyBbXoV+6/R3xqYxUBfoflVEjSzmIZT0DV1YIQ+CBGmWLLBC4Zi5dWARtptdhkfiVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ci7pozjrXKnsSdEk0ihQjCBPNWVpcKOluOksjkCPsgDD79ea1
	Damp6qFTNYJtD7fOFqd6S7XeuDohmBNB73HLA1S4ckT19Ck6JLVGN9qTYojvhAJVVrI=
X-Gm-Gg: AZFdTZdhQHlgXUQIZtr61vcydS0Bl1+1IssnuhBYXWu9D01XUhtYHfsCDtFU+fXihQp
	dyXGtJOhRR2bzibJYD2M6Wmkm3IEa5KIuIjLKz3QoqkoK3OwjvufKm9Q7wmkOQYtHE0EFJsdC3L
	wKTqzjh38UqtuuR3BdW68G2y0s0HS54zSSWylvXofLJrSLq/Rc6+786KctCXd9Kr9oaTgqpnibY
	7Prl67ov1GXFjt8KFHgh2PD4yKcKL3eSXmbeTpw8A0JV/XI/XE1oivQK3BCpGiMa82UaX8EbmVw
	83kwwHD5OoPd24t/KE0bjnnDVHjlFCp1mezTBOTFK2w01k7an+sA6fXV2dd4Cv164stzdnQ7ox4
	O6lDlu2RN1Dwt8x0EBz11tqnIXYjqSd/X62uF2Ozf8h5EIN029tW6PRhw/75dbtf59VZs1ifpC/
	0W2gG1Mf9ry/EMUDt6x1uVF40JYI08UoI+RccZy8rGlas1H0y3jYvN1KTti+Zzm4vKU/uzGev9L
	ej1DQ5nL21VFBf+OslCrB6o/MWVaSrONWYA4VjkLArdt9u9qyYxRAWagtrd1d1lr9yc2CHjvxQi
	bwrNM9gv2p2g24chRgvI1Q44vyVR6nrMZ7Gtg6L4nagDMCo1i1rxElIJYxQOXtHCZYntwYxnz2+
	65ZY3eGVzypuXCvFXyJMb1QeEYDJDLjFk51XaQXmi3QpGCDUPv84sh0uiJINyBUauo1Himdaaox
	LYLRZgqgcCMxd0nmtjAG6E9tRkpDVYaL7zhpLeSRgu/VHacMMUUvXhh2s=
X-Received: by 2002:a05:600c:8508:b0:4bd:86e1:7129 with SMTP id 5b1f17b1804b1-4bd86e174b5mr10143765e9.1.1797235793695;
        Mon, 14 Dec 2026 00:09:53 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d078040sm8231623f8f.44.2026.12.14.00.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:09:53 -0800 (PST)
Date: Mon, 14 Dec 2026 08:09:50 +0000
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <ax-XMbd-_PapAX4f@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora> <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora>
Message-ID: <ax-kTmRfUKAsfytc@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000956_445930_00B32540 
X-CRM114-Status: UNSURE (   9.96  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoquan,

Baoquan He writes:
>fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
>about this because I doubt how much we can really benefit from adding lock
>or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
>code and complexity to make it is not worth.

Thanks, that's fair, and I agree that adding the missing .shutdown() or
fixing a broken shutdown is the right fix for devices left in flight. The
reason I still care is that finding which driver is missing it, or is
misbehaving in it, is much easier with a vmcore than without one.

I have an alternative version that I believe is much simpler than this
one, and it doesn't add a second lock. Would you be OK with me sending it
as v2 so you can judge it on its own?

Thanks,

Chris

