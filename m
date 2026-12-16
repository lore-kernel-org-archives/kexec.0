Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9D2606A33C
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 17:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m2cnvZIi;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IcP+AOrc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=; b=m2cnvZIiJU62IN
	bVGkFUysSvVGHrZTvwTANJEhX5HsfnhZlp22HT0bGxNJHaJx4iZ4aGWnAeRgH8ofjDNQoXIfUyYEL
	CaAFEjsGAaI5kB9dz/XjR6+3aDnZVVK9lJstdgOex2MaX00UScJAL/EhnPfNjKKQUpOwdlRvBiQ33
	MPK4DLrL9cTn8N9+QL0wIL6RqjN/w5DDRbEFvId1llGABK2LgL9M2962raO25qa5JewJTU4EPVuYL
	mlU/6Dlgw0b6+kagfbSc3OH17RjjmbTMZ2qFtz2me3zltZPWzNN+ZkD62s9OD3/wgBqXh6mwrxViE
	Hgu35JLQMz2s7cX/xxng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtFO-0000000EgrF-1VKr;
	Wed, 16 Dec 2026 17:57:02 +0000
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtFL-0000000Egqn-1Sgd
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 17:57:00 +0000
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-93f2f2edb19so214823285a.0
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797443817; x=1798048617; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=IcP+AOrcS8G+ocxtFDfBj3+x0+TQzurO904BGTzoTHqJuqMBoE1HENLy2kZWpGQ999
         e3YE8+KNEOf3tD26a8P24KwmSPNXJDErTegANnJtkhJZ2vuv7EVjk5FrP+W3siUNF4Ji
         lQH4bkuRI/bcbXFB15i6BweGUE3iHb+zWuKJ9lycXhasbcLKdctUMBUJlHyWywPlKuDH
         3w/DZESl69wsoBx2q2OdM2vkrdOv4y2doi1JkMfoo1bzmhOF0RXjxEJQej06rV9FXOAx
         WqjV+vngCQzR+UtBeDyMSTbgxPxMq8oIdTxf/CXoE2zNmTPL4wb4NKDQ0i/kc0iGMpi1
         Sy6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443817; x=1798048617;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=dwMJFcpM6Ho9BSx6EOqt0C/Dkgi/7zdlDGgNgnO+JzHYUsCW/YWVuWscQ7dDz9LJ4w
         SbJnfbqR6+ZCouM08dhMjrjmo7ocgMdf6a0ntxFmfMsHRi+P61gSNmpboAaHXoHAKB5d
         14VxDm1RAxN8Vds2jK0Bkhr7TydvRolqGejQ/s1QZFyDhrAzsMQP7U9maXc8ubhy38qz
         PUbswZU7MD+bWFPL7w93HlkGD3VV18VXc9hVEE4bIFhl7jCEJw50TU3sE+5/0cKW46LZ
         Nq/s0pSXoE1a5FuSW1bT1bDBx2WLqPgxptn+eBO/tmgh9cEdiMpzEmVjWvnhLZhlO1Iw
         LBzg==
X-Forwarded-Encrypted: i=1; AL+hErEvVm81udBO+aesccF7ubzs4srI43L+VkJbf5gytl1jSxqJk54TZmAb67XkC1QqAMOabkQ4+g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEBBAMAOkNwI8nDsNNGpuPQP0iKMHNZV4zFGCoPb6SQVUoeYsd1
	IyjCFGYmAqQM6HttkqA8/tVl74iehGhagGoTAP9DzeUKM8oXpllSpKlg2vDXxEYN/T4=
X-Gm-Gg: AZFdTZfx29BNCO2OUpTC5qxPXYYTyhyRB8taXK9jgGYjZvmooCW9mrhRbVi+tF9YP2K
	ZY2BhOFUUNinBi6+BrzmSwNEIdb6J6vMOOarARXUAJtYFFBqbXlQ9VNts2DwNGVziZi0acDYP6o
	8blnubXLxl2OtM2rx/QJjGi3uy9mlgcRVyngnJCig9yWBasrlOWpnY6fYK6dnCWUNLHcSVw/H0l
	uWrOW8itpomcdxSvpcefIW8U0IpTQ9D+E0uDadr7rN92wlc3iZbJGkZ/nCrt+2qgZIBSgnmf6Bx
	P+CeLoKO7dybgL6aaYqUgBCJNJ1Twcy9kFCQOIT7Y7wEnhfp96NSe/olu/ZnuZFGRS1+4Ko6QCW
	d48ieYSfvmHDuGWFWeULIGP3GOJZeathro1ZYzfBRfWTi8EM7xlz4zVlFST13zQsUbzSJaXaeZ9
	IAip720kWPjtkiLZxmLCtvcccu9jHKAlA5HraBq3/d0uqYAK7rgdQoOJtxAboH43YA0rml1CCzC
	KYzZT4MS06Zjw2XL5ulz+B9NY8o94WymKu6q9ibjPszXmMkVOXk/iRIuf9BtxRVm6dhmUwLYUk5
	WqGzIkENuGl36UEHrwRN2bDN/F/HJZiZ9yXczElPF711WZXkC21At5YVu7nIc/6gOm6kDW1zn+C
	1kfpweL3Bl+hE+gRBz0KeVnhIIBs=
X-Received: by 2002:a05:620a:408c:b0:94b:5b51:c346 with SMTP id af79cd13be357-94d487a122cmr652929985a.24.1797443817397;
        Wed, 16 Dec 2026 09:56:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm226176385a.41.2026.12.16.09.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:56:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 1/2] mm/migrate: allow migration target allocation
 to be capped at a zone
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
 peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
 mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
 linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
 gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
 brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
In-Reply-To: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:56:55 -0500
Message-Id: <179744381594.1830275.737200575510357968.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_095659_403926_593A072D 
X-CRM114-Status: GOOD (  14.72  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 03:37 -0800, Georgi Djakov wrote:
> diff --git a/mm/migrate.c b/mm/migrate.c
> index ba7732389a84..64f515bcc00c 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
>  		gfp_mask |= GFP_TRANSHUGE;
>  		order = folio_order(src);
>  	}
> -	zidx = folio_zonenum(src);
> -	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> -		gfp_mask |= __GFP_HIGHMEM;
> +
> +	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
> +		/*
> +		 * The caller requested a specific destination zone ceiling.
> +		 * Reselect the gfp zone bits so that gfp_zone() yields that
> +		 * zone; the allocator still falls back to lower zones if the
> +		 * ceiling zone is full.
> +		 */
> +		gfp_mask &= ~GFP_ZONEMASK;
> +		if (mtc->zone_idx >= ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
> +#ifdef CONFIG_HIGHMEM
> +		else if (mtc->zone_idx == ZONE_HIGHMEM)
> +			gfp_mask |= __GFP_HIGHMEM;
> +#endif
> +#ifdef CONFIG_ZONE_DMA32
> +		else if (mtc->zone_idx == ZONE_DMA32)
> +			gfp_mask |= __GFP_DMA32;
> +#endif
> +#ifdef CONFIG_ZONE_DMA
> +		else if (mtc->zone_idx == ZONE_DMA)
> +			gfp_mask |= __GFP_DMA;
> +#endif
> +		/* else: ZONE_NORMAL ceiling, no zone bits needed */
> +	} else {
> +		zidx = folio_zonenum(src);
> +		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM;
> +	}
>  
>  	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
>  }

Maybe i'm missing something, but i fail to see how this isn't solved by
the caller just passing these gfp flags directly in the mtc rather than
having the extra field which then just selects these gfp flags anyway.

If the issue is that core migration overrides certain values
unexpectedly, we should fix that shouldn't we?

-- 
Gregory Price (Meta) <gourry@gourry.net>

