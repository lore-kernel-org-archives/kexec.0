Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F60606A324
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKlcAdvg;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W7RJ0CRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=; b=hKlcAdvg0bimwKBDPLbI2kARnm
	f0AqlMOpfeauAB/bw6Grb6etf+yuUYzlFPbWqZj6AxzE+2bkdl02BEBQY5pofZPi14TcGVHmUQD+K
	Uq09q2WIf/VoeEKnop7JCPwV3GRsr58xwn13cyrL6YQOS+dnS0kIqi2K+gGi3ol+90JDXRIec5eA5
	hzV7qcQzD0YRasxHWUwp8GmRZC4+lod4pPI1/F59ia62JYmcFPMpZP2eieSLlHaG0SwYhHVa8xk6V
	FxNQtLar4p4Gt2xug/PpPD+ORunMwqis+1sfWuAmNA/N+0KNWo20Ym6Ano29YQ2Q0HYmwA1yyWzi5
	8wmHoW1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJtD-000000046vK-4ADg;
	Sun, 06 Dec 2026 21:35:23 +0000
Received: from mail-yx2-f5.google.com ([74.125.224.133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsz-000000046XO-3TPH
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 21:35:23 +0000
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so6699197b3.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 13:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592908; x=1797197708; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=W7RJ0CRxS4HuHdizsxhqlknyNCsY7feNRuRTGPHMIdI42sPOmno9jk0IxYBdpyAjCg
         cIpoI6Wfte62UcmY82Ss/ln/TsxH/2MGFyYNDfVQ8Dcyi1mC6cOgWetWxLDbK+vygKKw
         fK0PqtJiYiwL5yBIxBHjaKPpG0/foy/JT5IKU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592908; x=1797197708;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=a4cFSM5Q4wLX+xMLdcxysynPZTa5hLGECHOhEhrwuOSFu/XbfIBpHlefeOdZJp89rD
         iwrtxatslleA2iVa2v5IXV3gJXDhs6M7BLTOE49qUqW7gGYaeGkJP37CuiOdLp8gjWJx
         F6lOfeWZ2Uu/LcQib4E77M8CFy9KFjZOWVF3LFBGUISVnvaPiBRQ+lYIg7GVTzujp8Fn
         FoJdwJx4ab+v1PGTMrlAU9/zQxeBqRWSIc49rhpx6TAWyz3MEu+meSVNP/oGf5YJS8qN
         G5Akv5qxvydIsMfN5uk++AO/cw2Fev53VJ2Zu6++V+EwPWMcIFnKSLl+KxuMV0O0pJ2D
         pt+g==
X-Forwarded-Encrypted: i=1; AL+hErGcy/Ddrdv7TzLU0wvLu9FwqQaWq0J/xtIyuIHeBOwvv6GtMufJnhDDGnQm0kXQJ1AFUrcM0w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGj5O2K4OMrbE3HHmEzUsfpJmV5h05zHg9xI3L0zIa7mHTdcge2
	X90geoQiHdmdmTRMUz+QlERVkP3qemRgQR7VQDQghO8pHv29YvoXkhtYlWeR3/XrVLk=
X-Gm-Gg: AZFdTZdYRu3E8753kvjz4w5OalwIjdFmIOAxmauZU4CtPs4KiHpveYaupvq7T2XIgXB
	7/ysM2gUjwvmQq+37rNLzCyhOF5qiQkWFnSayCVGc9oZDY28ccU7foGnngb682/rgFgTWObMflN
	w9K9VOtz7t+pqABc8anqCM9jVrsD6jw5YqLUZCpAYU5F6EsVgmCnlQiPewQzLA6Jlp3e5+dbbix
	9rMcVPe6OT+J3TY6vq0ukbTkZFOsfDe0d5QuR0xbVEExgh2ZDyqE6FD6tdJdlOcQko4455IaB6X
	wxEwNaJ8Ue/nrfB7DQAvRsOFSKpAvNDkB3IqNOQ1SP8TcWRPOSiRixyJzNtGCnOkY6CAAHJ7uD9
	dO+5LYLxIjw+XB2IzlXCDStdicMJZtZr/Ci9HVIjdLxYU7tqMMzgXKTQQCYOnm3zji3KYSit4tM
	IgwozIL+SlM0MCO8J6lmlwwOw0QFVlNDROZu1wLlOGhcChdQRAXuREX7yr99T8UuVo2yqQoa+rZ
	CInTArrWBDsuLGUuBy1hMe06sg3vVm1rMU1s/V6x1sdxWR7jxPkDZE0JLBVuPnbVQKGczri2EFs
	9FkbNuONN3T0VT7Td7HcnnWlH04bWmdNpjDxAKyg6C4fZF2U9Q8gL/ZCf9wgLuwD1hbg+83zv/G
	GDtIKCxhswu6WYQWVSX6JA6M7bp7zS481LZnAITohjPatCsHkCenUns1Q3FcPOXp9JJPo0tF4IP
	TntWy3m4jDyj2zdLrDljv5p/MGSZ+dSAPh/inkL7lAj788oqTosaNg4NXHlJW6EQCu3VD5xTdqh
	q8ov1jJDsqJUFeKP0oLM2M=
X-Received: by 2002:a05:690c:c:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b660dc6a7fmr27520487b3.63.1796592907679;
        Sun, 06 Dec 2026 13:35:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f6990b16sm21009807b3.35.2026.12.06.13.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:06 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:03 -0800
Message-ID: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 0/3] kho: exclude hugetlb_cma areas from bootmem size
	calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133509_921032_7FBC2A9F 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Suseendran, if you'd prefer not to be credited for patch 1 or would like
to resend it yourself, please let me know.)

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 57 +++++++++++++++++++++++-------
 mm/memblock.c            | 75 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 33 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.56.1


