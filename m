Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190E0606A320
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 19:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hqDBYSKf;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=A3kPEfmj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=; b=hqDBYSKf50HTti0HroQ2uR1bmI
	RAA0VlIpQ2ARjXA9ScluT+MM0c4ZEc8MB4pyztEOOG4EDJc0FJ2/czKlPb02TfAvir6oiLPMM6wuy
	qckX/+JHGmkCkp0W8jWLFZ76adOvUlZ3vS36UP8sPkqYmHOuUMs+5YH54CMeNFk3fw8JliZKKbaud
	QPXMfipWUN8LIfEJBl8yCljCf7n+Kirh4c8yjA3qKX2HsKbWyPKJtYrfxiSaQ9dWweXA8QRj7/5KR
	wb3JE1pS3nN5pHTdFa0L5Pc1Dn2vPrOwqFAg8F6gnzdQxUo8cof/JPg50vtKrIVrFw0iuRVNflUjB
	eUd6V6qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduHR-0000000Eqi1-3ljG;
	Wed, 16 Dec 2026 19:03:13 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduHP-0000000Eqhc-2Mtt
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 19:03:13 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1869276f8f.2
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 11:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447789; x=1798052589; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=;
        b=A3kPEfmjDiEjA7RVMZNd+I8hM7gOrBZWMMoh+03wBTy7WFAuYCf13r24HPvvUrEOX6
         yc46MDyhvfqUVXxpegtFES8wa5iYZWGKnWxgq3DsKosBiIRr2xSwbJjBbbkvr1B4uAtX
         olQ0kG625xCOFGP8X8RxaddxDs8v0Ux6tk02w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447789; x=1798052589;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBBkALZ2lwvexZj8r78tt+JPwvQvYIIahF9IMTGPSSw=;
        b=SnFu6nWSO905JWJWLtYNNQPmthMYpUgZpGYi9tYUPCkntfxGvV4GHjyCqWTD6mSe4T
         8KDesCy1V7Gkp0g3bdm86HK8UrS/yApiKSglELCYpKT4FlXYS45pBIC0LlK7BuE11+6V
         r0Xo5/jROriS58GgsyJ/SCAypkmtgmsAEHHdU+Y4srmwkxPiv5pOT3IoITvueUyJ4fQI
         bRvVBpgPVpI6Wp7xllkQre+TpO2O4ChDeVvglTTkASAAvCCK75T2N0t7bXKLmDEonH5t
         7f3DpIi+wdBLof0kyvv0CKZ2GSgyH+Zp1+Bf8AIYmZMxqauPCdQnwejurdBKFKyNO7Op
         yvbg==
X-Forwarded-Encrypted: i=1; AL+hErGRlcPP5qTrCQk+xNkSeRnoaM2/7KQS/0sJFarNt9mbkiAn6Abt4fK8lvr4mLpJFU2TysQyzg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG2ML+h7hgLR7XJmiA1gDT87HwJeHrJhL9c69GxfvIj8qWm+jIG
	FxkJI0x0rT2ctYXpYCqicvJWnMRfUvpYdqDnCD4As2Cbb0mcZiHK4L/vnwl6dq2THws=
X-Gm-Gg: AZFdTZdFsBP0xGXfy49Pin24TCeV+/ZTBq3l8DcRf2/tjgIn4ZdF+BpldrEDQm4xAZx
	1Wwamiuq+6GfcNzeSHZNlQVNHA/xJpOhUhOl9e97KktMRXUNCYgw9AxXv6SAemZv5RUHP7aqsDW
	WHd3DrZCb8gi30wKs2eW2XVe/6ua6KwUqN6+pQTRp9dXQcghs5IyDNJnLuTTqfBMtoCWmkXntOK
	xo13JWL2HjmBsxkrYwGVn4u0DePraT+yHik4G/lSQBL5E+2fwWFuaT749V2aaGJP43PgnPvqXOm
	7DRgdP2bnaOyBVP85OtwXmTt/EPvxKzoKX0/6LgCgUrmy4afn45INpiP+jCRU+H6cyvav9cuXZs
	pPHVWmEXYMkYEBhbN1vC9FEu0NWau6t3MDGV0GC38ToMcV02vQ9HLlQ2QR03I970p/VsDUeKU2S
	SzRTdEGm86Sru1qoVwSVXrIa0HGZ3a720WAO2WhjiEkVomFTHXx8PGVBcd472YosVAYfl8uiPob
	KP48a3Ti7WeDhrdr1qco5KHH053br+/o07vyjVjqGwazLRRWuZZiUzzKqYiXwj73iJDosZsSD7P
	e6zO4LHG4h4CPjjlobmX83TX29WErluZr21214vR9P1exfONMUat6IjB7zelfrUlzdFfLAjwIRM
	1bcBYFKI0rMTc8E0oZlpj16RurD1cS2+QMpYAlAxFSQ4NckYHHizLmlWg9BmT32VMPXFvSo9O1/
	WZh1x6Dmjd0TLdoWz0xq8gVo5h1hEqciiFDRqOX0n4oLW+UslTHTwMFrWRibJ6d+MJiLdzfhev8
	5q06JdPlANzzsUjXXXwKN+6ExkaHBdwGixVOB6NtpuFx5gOtPQ=
X-Received: by 2002:a05:6000:184a:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4ebb895f0f5mr916841f8f.53.1797447788384;
        Wed, 16 Dec 2026 11:03:08 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm7714856f8f.53.2026.12.16.11.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:03:07 -0800 (PST)
Date: Wed, 16 Dec 2026 19:03:06 +0000
From: Chris Down <chris@chrisdown.name>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
In-Reply-To: <20261216010411.1220204-1-skhawaja@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
Message-ID: <ayLgasbsQEZZdj1P@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_110311_614061_C6EF8CE6 
X-CRM114-Status: UNSURE (   6.57  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samiullah,

Thanks, I've reproduced .finish() going AWOL in the next kernel when
holding liveupdate_flb_get_outgoing() across kexec, and have verified that
this patch fixes it.

But that said isn't it basically the same in intent as this patch from
Pasha [0]?

Chris

[0]: https://lore.kernel.org/all/20261118212845.2855249-5-pasha.tatashin@soleen.com/

