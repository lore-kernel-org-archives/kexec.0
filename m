Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A446606A6A2
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSfkDuVk;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpd32ugX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=; b=OSfkDuVkW06AE1
	HG6eYJ8ahDDn5Z0IQWblRGA1bSp9DdzqGQbfpqGxOnNcYHBln8PMv+me4pvjVLzBVWSwksovvLa+T
	fNYvXYQYd9YRLeYle+YiVo6QTFesDhocpihKrw4vHWAWwToN7nuPt45TYglJuhsc2czcgnBm6BqBe
	qRACwVKZEA+jxZbXWdjhXt+3JZF0+N1DcecK3ek5IThQe3xYTTOnvHDrz7iame90LpY4NQox8e64H
	41hGFruvyroagoUM5t/4dIFqe3O9drCDv3v7DC5kKZddY4kITRRe9/XIRhB2X037WvmZHmUdpsKZa
	cu05nG9wWTX7+EKsetCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaopQ-00000008Im1-4ADf;
	Tue, 08 Dec 2026 06:37:32 +0000
Received: from out-131.mta0.migadu.com ([2001:41d0:1004:224b::83] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaopO-00000008IlZ-01SS
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:37:31 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711846; v=1; x=1797316646;
 b=gpd32ugXbl8pPB7I+hAivoMr4dFYYVI7SSBllgpEvowhXi/t7XkyhAGpNl0nKUF8dQzVz7LJ
 KAlcXKlLDPcHw1RdoqRJmAtaW2zIrDrLhvg3kEBk+AZatPa0YZI4oJKZ7XRAl309JOj3qcX7N7J
 rXqhB00o1gu+EkYdR8nLY+ds=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f9e09a51913f81af;
	Tue, 08 Dec 2026 06:37:25 +0000
X-Mizu-Trace-ID: f9e09a51913f81af
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axd2FNBrnj0e2zS3@chrisdown.name>
Date: Tue, 8 Dec 2026 14:37:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 sashiko-reviews@lists.linux.dev,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org,
 Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>,
 kernel-team@meta.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_223730_213238_F6603252 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 11:14, Chris Down <chris@chrisdown.name> wrote:
>=20
> sashiko-bot@kernel.org writes:
>> For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with =
size
>> covering the whole per-node CMA area (tens to hundreds of GiB) and =
align
>> as small as 32 MiB on arm64 4K without PUD section support, which can
>> result in over ten thousand full memblock rescans per node at boot.
>=20
> Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K =
pages
> always has PUD sections, and on both architectures that support KHO =
the
> gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So =
it's

Hi Chris,

Of course, I'm not entirely familiar with the KHO; I'm just sharing a =
piece
of information based on what I know. The arm64 platform supports a 32M
gigantic page. Because arm64 supports contiguous bits. I'm not sure if =
Sashiko
is talking about the issue in this kind of scenario.

Thanks

> about one retry per GiB of the area and the bootmem it overlaps, which =
I
> don't think is worth changing kho_bootmem_overlap() to return the area =
it
> found. Or what am I missing?
>=20
>> Also, both the comment above and the commit message state that =
retries
>> scale with the overlap or bootmem size divided by align, whereas they
>> actually scale with (size + bootmem_size) / align.
>=20
> This one is right though.


