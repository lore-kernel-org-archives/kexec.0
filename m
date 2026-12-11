Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35EB606A681
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 06:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p6whrpwW;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UjDHb4Qg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=; b=p6whrpwW1uvNeyZU3TBZfqMRg3
	UBWt1u2J8foXmBFF4Xpz2gL9BQPpWVWgj+8TxKCR1lQiOL19gcqu17FZb0Dyzksv2h3NIl9JtUp4n
	9Wzt9niSqwDO99FmqNpCNq2Vdj0EiMmR1xONiP2LE+9zA+g4RwT0C4pqmHVzliu60hNNPYc5e8k0c
	UrpLsmR+qfD7N/X0/ny8PQYc14SPNf852x/1lD73qsrWHti+A3ByLy/GMR3UKGZHdRb1pqHG2nQzq
	ED7V+C/NKTeKEMXOa9OPIagKN5fA7b66CXZVU1SL1aV+YAIzMrBUXikDxgspkYW8VUKwbMlsAN4l5
	B9McOiWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuGH-0000000HRzj-1WXt;
	Fri, 11 Dec 2026 06:37:45 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuGF-0000000HRzP-0DGq
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 06:37:44 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-68025ff7ea2so535710d50.2
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 22:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971061; x=1797575861; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=UjDHb4Qgsz26dzq/960xayFdAwgJQiInlE4y+JNpv9S5IuTjjWFe1D1HFKjc3+Y7R5
         Ez1FWIrCTQcQ0Ma/bGb+KS/Tx3sMjxNkVkYr4JPpiAICMjy27zVSdVRmfmfy4UI0DNMj
         lckhnTJbn880hkSnJk580Zdtn0FaJmh/zmPXI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971061; x=1797575861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=iCDY4644uCizLf4LKSOUoKtTZrvZiUaowgpRN0KN4ZnnNjPV9VC8VQh8UMttav3Zxf
         K/s8CdxFM6C7+CozvytCvufKXPGg6FLRfnLzX8NPFigpElV/tIK/v7vnP5faueblFS9g
         BultYhJmRlh+VMobe4tN20l4xYbojagHtyH5tHOVEv/jgi5GsUcg28pisdT+Fvo9nsAl
         vTDAjBesrvfP01VMH6f3qXqaBo1qqT/SXbe+nGOWn+7mhW3B5Xs92oqGWT1CVmL6BiHM
         pHg2XjB+2OHNRK0ckIVel2lbQB/lj2XFK/8+/TLjhOq8UBaZxjbRlC+zRZOuWoPsEh9I
         bO4w==
X-Gm-Message-State: APuU4Z99tMbb3ktKBrfE0qZbYTEBQfutiWsoA3i2yVDdGd4/0k//wdvU
	cDp+l1Plk8fZ8xL+24XQDPYSkqK86JvrnhGqz9YbnMyv2XFVCL7QQB3gV6y7JSxvoUw=
X-Gm-Gg: AZFdTZfFU3reU0uqb5Ud+bFJSVKW9rJTCFiMJHnIUyUii27dhnAxN4wLmvGkBPmE8JT
	LSpjBT2rUl1zDMMI+OwKxCl9xYMDMg2DHRFROElK6IF14hHeBGwrJiX/SZDNDmsuIxl+xIK+Huv
	rcvwAvJRkNZHvLDaRKILnDMAini1UBCGq57P4WlKO0CZntpWsuTY6PbRNmpCeiKZhQBNvRuNsFl
	htb8yRXDwJolB+QCl+eWK4rrDu91G2ABEbRpwKqBQ5b0BlQf2RG1UJuFNZgsauqcyyRPX2uh3Gu
	VlYx1gOwJjAE9g0i27k08wunqs2iN6zCMzs+TpN1LxFD/XUktvgXtDEJDwf7LatuUuUSXT9Pk/e
	GU8qEAkC8NzegpXqw5SWrlPvMAx64ALsEux3S8hEHJz0+GusleVQJ/EKSpMB2CUPr3beMzLCb02
	r+aYV1HhgLSSml+sVHs4k3CwS6cHe02JbCEqhT/7IoZ4xzsmpO6dTfi9lHiN6WoEgUDVt48ACoF
	pC6X3BJhgB4QuLNIBM/aT19yTAvypvSUDiumnHUcsNhAjf0gIKGQbkvMRR9J30pf+DbuNgJfSZf
	YFK5MK6eLEyY3arBPQPAsqlovkaR8fe1u/EeyHz8Y7v7eYmmzH9NYEPcylT4dm7oPUcgd2EVKet
	fQQlFM7Qbkr1WaEpXmVt1OmX4tagjof5NueT8V9mZfzXBSkWleqKcDCclrPtdGojBaqw7kJD5Hj
	gdGEHTQHTWpuzdgvvzSmTlSNymSJN9OLIW3MfRwI0It3Unne5qYS/TAqHx+C99OxR0m3Y2QsVBZ
	cIH4CAZGpI/JGdfCks=
X-Received: by 2002:a05:690e:47ca:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68050124cd3mr598980d50.112.1796971061573;
        Thu, 10 Dec 2026 22:37:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf3108sm6576397b3.35.2026.12.10.22.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:37:40 -0800 (PST)
Date: Fri, 11 Dec 2026 01:37:37 -0500
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Message-ID: <axuaMdk9dC_cDqoK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_223743_114616_A4047AEC 
X-CRM114-Status: UNSURE (   4.70  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this makes the cost of enabling KHO much clearer.

Reviewed-by: Chris Down <chris@chrisdown.name>

