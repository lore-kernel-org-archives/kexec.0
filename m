Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D9C606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6ak8D7v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GKv/GuUTUHJGesynyWd13l6FZCRq80KgP/8chA+f1j0=; b=I6ak8D7vNpPJU9RV/Ule/d6lDg
	G9uckqDVFVwStXXGyKFlR9zXGmtpK6O/VKUM7FOKgXSbu8xiz3eTUVYwoTAc8X7laBkgt0tdtdtec
	GRDsgyBvD+sP9MdYPMis8NO9uRnr8yfrGWWOiqZZQGU2XHecDHTo/31DolB3zHaLS9Vne1iT3CzNP
	rdjkYAT17APTSyJFrbZewU0QFhos33dtA3kk9ozNR8IAnaBX/otvRWHk+UDdAbbtNiIUVuojWDd9T
	0j60XJ0CDCIQU4fx6xh4K9Dh2619BZ3MlyX7LCdQ3yQEzyX7vMLX2+GCfsRuK7YpGZTC7RLcza61Z
	l2t8RWSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdm-000000094a9-36Ce;
	Mon, 14 Dec 2026 22:35:31 +0000
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdk-000000094YS-44dv;
	Mon, 14 Dec 2026 22:35:29 +0000
Date: Mon, 14 Dec 2026 17:35:26 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, 
	Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Message-ID: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-3-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214174009.95841-3-ekffu200098@gmail.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> reserve_crashkernel_cma() prints the requested size, but the reserved
> area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> 
> For example, crashkernel=128M,cma on arm64 with 64K pages prints
> "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> 
> So print the size of the reserved area instead of the requested size.
> 
> Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

This just for a backport?

I think this conflicts on mm-new?

> ---
>  kernel/crash_reserve.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380c..84b8d31cfc55 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
>  			crashk_cma_ranges[crashk_cma_cnt].start +
>  			cma_get_size(res) - 1;
>  		++crashk_cma_cnt;
> -		reserved_size += request_size;
> +		reserved_size += cma_get_size(res);
>  	}
>  
>  	if (cma_size > reserved_size)
> -- 
> 2.53.0
> 

