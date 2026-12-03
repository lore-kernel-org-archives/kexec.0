Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CB3606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6xMtB3x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxGTAvJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dlg0FTo6FI2e+7ukKrBArVMMYnz7dimA3vl3m4N8U7Q=; b=A6xMtB3xRGujmdExT7vPfMm+LA
	7d8t9/20+4hvwRBTQIdk8GiOPTJY0VLlQnM70fHh3RSCi+QcK06u7CLGNu7Xh3P6Fo9RKyA2nWYGY
	oGXbybmDPZ+sQvLNH2g0A/fAV6fnhke8ZSuDbJNYIBCsEc5rUoYU4iIhAzE2WpA/Zwe27zzu42NSQ
	xJXHsWIdlcX7jYwkw7i7VMVKHj46+pN+Gz71YJPwthV6lK76eTsFlhLDaUsD8NbtxQdJ5yG9TLZWl
	2tZNZewQOT9DB3NoLzGdFWowDBNzPo0NuW6Hk/125ctyOr3Xo3SO0Wb4xow0J2FR9+YCc9qo4659w
	GFB29eug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYug8-0000000D5K1-31ob;
	Thu, 03 Dec 2026 00:28:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYug7-0000000D5IZ-20fD
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 00:28:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 94ABF60D3E;
	Thu,  3 Dec 2026 00:28:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213641F000C1;
	Thu,  3 Dec 2026 00:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257682;
	bh=dlg0FTo6FI2e+7ukKrBArVMMYnz7dimA3vl3m4N8U7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kxGTAvJL5VeEZpZ0EkFadLgQw/yoE5/sLBbAgHmsbWjZr2f6hOkviD0uNWzSQomfb
	 Wu/8Wa/NZrDqnuqNQtX4Tsvx8/fASXT3YgWusO6nS7F3Vwl0zDXFvlXWlsG2PSIrVl
	 y8gj7MZGiVbFoBogpIc3AvbJIaDoN1c/mDQViHwLLE47VCm2eA4zTzgtL8AXzaoE1e
	 kKyvrhk0re1k3yJBZYo7JzsXbeQOA5gYBIUzfDXKqjS8YIeUE8VsYMLIo9GUJea3c7
	 V86DPmBs2diiCKHA8HRgxSNRoQPblZ0j0fE+wAGWxOuB38bX5t5kA8RnSI9EQOxjHh
	 3237uu2LKXVkg==
Message-ID: <sashiko-outbox-246849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
To: "Suseendran Bhaskaran" <suseendranb@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Dan Williams" <djbw@kernel.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Borislav Petkov" <bp@alien8.de>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Changyuan Lyu" <changyuanl@google.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Frank van der Linden" <fvdl@google.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Ingo Molnar" <mingo@redhat.com>, "Ira Weiny" <iweiny@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Michal Hocko" <mhocko@suse.com>, "Oscar
 Salvador" <osalvador@suse.de>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Will Deacon" <will@kernel.org>, kexec@lists.infradead.org, x86@kernel.org
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:28:00 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 11-patch series:

- Patches 1-4 and 6-10: no issues found.
- Patch 5 ("mm/extmem: add architecture-neutral external memory..."): 2
  potential issues (2 Medium)
- Patch 11 ("mm/extmem: preserve carved regions across KHO kexec"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202001946.1226=
273-1-suseendranb@google.com

