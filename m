Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F96606A325
	for <kexec@archiver.kernel.org>; Sat, 12 Dec 2026 17:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAky/EGc;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MCul7TM+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=; b=TAky/EGctqV9wKI2mmvf7T1GbR
	fH4n6o4FK8/L05qWNkb+vYlFejx689RjZ6HV4X2BgJ/qashgaGt7pQ+U0ooro0TWKBBCt/ZGsInDY
	gGSd7IrcGOeBbQtyy8qLy+aTTuCyBH42rxf3GrlcdUCebds94IyIP3UzE4YYozQm/U+SOa11grn9s
	GdVY0jEzZnLUhIsW9D4knpyWJwg+1uqNTqd8dP2MRUWyGqaIz/XQ7ZfxqaC5YHAmIcrWbigV55yO3
	w70ASIFYJajxJluImVsQ+B5D/1ycsqxWi2Md6XEPPtG+93sIMCaPpCm6ZgljMq2dPuzRPOBovYRxR
	jqC971dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQlw-00000003MZV-3LXR;
	Sat, 12 Dec 2026 17:20:36 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQlr-00000003MZB-3m67
	for kexec@lists.infradead.org;
	Sat, 12 Dec 2026 17:20:33 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13907405e9.3
        for <kexec@lists.infradead.org>; Sat, 12 Dec 2026 09:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797096029; x=1797700829; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=MCul7TM+Cr/kZQ4izQ1EW/i3aktv39XvKqEOxW3mvF4oqSzkgDZw0t8V9nZM96DrgA
         EZmlFzHbkuDT0koku9xIi7E9zttL9lDdFqEgjfLU7qY7Umd8sxGITWYxXUxndUPg+vHY
         EhgYB0ciutb3FLLnAJxexpQjvuCevai3lbnCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096029; x=1797700829;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=v74YoVgLi6JcPrNJ/TqAJjSO+AKwZdb/iMIMBfukTUDUkFljeXWsAD9GeAAWPG+6Ie
         3UMUqmvzQpeDz4iVuUy2G99wjWSp//PpljtMDNj1MGONFHGUfDRoZ4J60dsODKjuTO7D
         XuMEOlgC9KJT1q/+gj/ZpPSHjCzhln+33eNJ9MBFMbmK8EiRe50XLCamfmcUDNCDnq6Q
         0cHmbiTGA/1ngNDSxpBzOnNoBCieKLY2MxTyUqD220lSsf4nxwlz6hGe1N5OGJt7SAMr
         fsfeuc6AsQQkBNDTfdZdNU6n9JT9fR6d7XkdkyPDdChgeSV9JSQxhfGC/sHuaNj6ezbH
         hLTQ==
X-Forwarded-Encrypted: i=1; AL+hErHI1MPE5iIQCS72l53TdidR5X0t/PVVJYeOGhqU9F05xGXsi6GKeNa+123gRLosVTwPhZOUAw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/3yfcVnMmxSP17h6k9D5YojpqRZl4lZp2nZBrB9RwC48fTuXx2
	X9DDKGteHypnXqDMaYjAcXK8y/lhn51PSHSFi5bBnEoXCGGItAGS0hgTuyCX3gTp0eY=
X-Gm-Gg: AZFdTZddj54UGqcnuB/4Ssf/X64eFqlPTkvf15JJDA9KvjAwlY8qRammCGzFCJQiySk
	VM49AJt5rb76cLLX/Ko6uEp5X12LZmDhm8d9Q2mnaztuFz5oFq/w9mgEIsY8tdSQZ2QB5/vQmh4
	/KGjnZN1QUP33AGbz/b8MRGqzkvQTMies6+xJzVzLW9gelg1ylgdJ2Sea504g2rfepCEu/9UpIt
	f9lt5lT1RyrPUwoqBq1helA8qP0Ev/3sboFSprJulUqg50UXey5in2RaX/j5Fq11jR6ufci8K1s
	Fp2BpvGD+Gl7nPzz0YdD9SztPewSYBRQu4fKeRC3Bx1ldn7dXK8zYQmvGXP3cbJELOCj8Vaho1S
	tdDGpYnEDcq9SlTzhWIXEqBE09rUGDYbikAXR627NRhbJxHXAW3Eh0d3lDJuVaUCAqbguj+Nlve
	CVSJkdIP+hG6HuLqN6jWg6k6MpA89VQAWB5GxSyq99vKXC2Rpk2kBjM1sz0ytj67nBV0hjcqC6O
	KWLb6fMlCo0YLQS48NCuAseF/AVj/pGK/QoOQUbYgfSYTAM0vrfYxo+iLUuH7Oyq23LUsxReeNv
	x3XfZUpFLnDwXpNBgMHFwz7CQweJ126bfyD2HO/tNzHQByH4Y7vAs62usgGxdauv+4xkktm6wca
	9jREZ/uL9af3t8Jt5RAUJk/yLs2hGpkfcNgsCQr3Ua2n9EeQ6pH2gYyy3q2MbJW5r+8NvUNInHQ
	nrrqQFBUZa4mxvMB+o5eYhbbIlrS8gYIPMrsUOyhXWK9UsByMg7dgKR7YL
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr25723735e9.22.1797096028946;
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm204752645e9.5.2026.12.12.09.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Date: Sat, 12 Dec 2026 18:20:26 +0100
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
Message-ID: <ax2CWh_p9ugz4IlA@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_092032_007927_6D4926A8 
X-CRM114-Status: UNSURE (   5.36  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

