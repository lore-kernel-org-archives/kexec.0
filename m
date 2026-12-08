Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF7A606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 03:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ay604b8i;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TxN5P935
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=; b=Ay604b8ioFUlFfwcGCV07Fq0ML
	rgE9//TN6kUvPc2AYwZwEyxJZKe4UhGH+O+XGWBMI0UxW+wgQjzzN8cJuSFxkQVSskUrIKdvZ7eSz
	aGW//EHV+rvUgK7uy1J9jv/9FK9AZ2ClpjlNmJ0nljoZDuPszIuXtzZBFAN5G/1DcIqG6KA262tRk
	zgIQv6KaJZoCPvvVOqDj1lU4+RpLVPfdwfaGoPHnXltYPyB7nx2g5haSBGBUfhAirYeq8NgAE85Hg
	fb3m6X2omIXKJ85tCAotjRZy6zj71lCd38tk995+7o7CSG58LzaEk6YVpDqDLrAu4MUi2+n1lMGNP
	IUYnUIbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalf5-000000084EY-2Sts;
	Tue, 08 Dec 2026 03:14:39 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalf2-000000084E4-40uK
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 03:14:38 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2199108f8f.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 19:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699675; x=1797304475; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=TxN5P935TNUn04ZEJ6E4FCjt6wBflG31Oyrqws8OSbODUiUgvuqJ8ndQgReIH/+Fc0
         031FS5HFA+tUwbVhER4S6bvu7yTc5GloGhK0hwsYra3HmE3G6/TioYdasBRh/tD1nvPE
         a5b1yTPm/KmkosqlI/Zea59sQ/UtIWTLHraW4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699675; x=1797304475;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdBQ3g4wkY+5oAXRUJLt4J8E4etFQsCL+6nOypE/nSw=;
        b=MaPNI6L8kReq1gwa9YXydYFVkiJnI3EEf8eWrOecxGYCvnP/dOo2OyxZ7EjYyqyFUb
         ij2IIuJ7kqX5xol9GbSkT0YQcuiDREaAT9VbZ5AJRtGPNoPcfwvClV1esh6WMJAX8p8d
         mxuy+yyvw04D5QS60bpehxqSFiDHQNl5d49W+F2qk5rveEL1+RXoOYNLTsdCpX4QUCl7
         TozBMI7bP918S5+CxmXgoKTsRBCikDnSFcEmDFhqL0qWVHHHcHGtqn5Jxc6d2v2ROxuS
         QgIm8I77zOIssbBBlhkGY4SSpAyqwn/8qg+G9tBAUp3qoSkPuSJ3be+V9wCHBeDsOK5/
         eO8g==
X-Forwarded-Encrypted: i=1; AL+hErHfeeorQ2XIgvXeLVQ8s/8XggBuMVJWu5P8j7inEkcH9DDPd7G5P2trtE4VgGl7b3SltlvrKQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGLQLYU4A8sekEUcaIqzf8SXoQ3Humbv9WMVMt3BFlZnc+fdBtZ
	UThoIh+kzgrtdcGbYnhz2SHfJ+45JBxP72YzGN1VJpvpsIM89VwPjiZVjGpLwRfaPV8=
X-Gm-Gg: AZFdTZf0GdKr3T5koMhhjGmcegzgSpL/CQwjnjDp9vrb6umYccsCDMoNCG3y2K6lWdZ
	9EWhWvWVsRITJaVMmPPOvOf8I52zbza3Kf9x1u3GSfzkLu7Uko1n5uHjz+2jSdlSoTFD8fXjq56
	+0BGD/dW2hi4OLOl2HGYM+WSZK+4gWVO3eJOL7RQqdJvdS9NctX5Gn5PJrIPAWmTCI1WzB7Bcfd
	0a4tHwMGcpBBAX129HAYr+ZjU90GdgtaX0tljc0EQDrtZCgvx8z7n/xNaTIk86PFMA5qKfqdOG2
	uwAKJyaFXUydfG420xHVUShQipI1nGDN7ZkY2obZNZ4Zr0A68rFxx0FDHZjA2uUDz4CZ9l8asbj
	UxmdL3G/qqEVhD9Ukq98BZ8dkjNRguav+jrjD5tUWemStiNp1E3JZwgsYGR2tq76MAPf2AP+Jrf
	JX10agr/om2sOY9VMqHslaRKeZuGD+xBF7mYHSAT7V29OoWo0y0yzZo8iTmQ4SqyEV3H89zTy0f
	bZjS+3k2lUQ8fAGgeR47b5YO8eZwFWKhd9xp82cVgMMbIpuNE+sSVaU7uEfrq9ny8zYOI7Wy5T2
	OwPtJlBP/8+9hHrqlWfO5G5r67WLWWzP3cNF8Lk9K+x9BkIEr5Ig3jRvx93D/SG3ExS5egi/Q5p
	3M89O34DWhu2tesyvACmIpaUsarPSlIs5akfFfhl49N0fY2801+m67WMBGNRnwI1rYRTjUnxVNl
	levcMtFZD41RCcqMfaa73C+FT94kn+5K8cdIyq5C8u/hcgElcR7nMyz3xWOkhA
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4d1e9b20846mr24371442f8f.15.1796699674872;
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm27679015f8f.49.2026.12.07.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:14:34 -0800 (PST)
Date: Mon, 07 Dec 2026 19:14:28 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <sashiko-outbox-255195@kernel.org>
References: <cover.1796592593.git.chris@chrisdown.name>
	<34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
	<sashiko-outbox-255195@kernel.org>
Message-ID: <axd2FNBrnj0e2zS3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_191437_023078_158D7130 
X-CRM114-Status: UNSURE (   8.99  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with size
>covering the whole per-node CMA area (tens to hundreds of GiB) and align
>as small as 32 MiB on arm64 4K without PUD section support, which can
>result in over ten thousand full memblock rescans per node at boot.

Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K pages
always has PUD sections, and on both architectures that support KHO the
gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So it's
about one retry per GiB of the area and the bootmem it overlaps, which I
don't think is worth changing kho_bootmem_overlap() to return the area it
found. Or what am I missing?

>Also, both the comment above and the commit message state that retries
>scale with the overlap or bootmem size divided by align, whereas they
>actually scale with (size + bootmem_size) / align.

This one is right though.

