Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF193606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMQQbiz/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joDQHYMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+kFrwcaorBNCyNGyIRG+FoCR13fF+2jgq355Im/JbyI=; b=DMQQbiz/Dg4Jqr
	r0VWnPJIE1pBKjuysa7ks6H8rO3WTSVr5U/rbcA6t0X/uXD5QS5hxj9v03+yJm8+v4JzjRM4E99Wv
	bzun+s+TuYOb64IYwct109F/39upI7FsziSNWyZD6rZUtjuNB/AJjolz5M/LuVlVy5idGUHFyxKnf
	eI3C6xygY+zl0FT9fQYQcE8GEI1sduVxzu6L8Dzh9GEv8VL3dctQuHOQcExPN6wdfKm7cAJ2DC0xl
	mXSrnXifKpB9kh5NYOin48mLLW+XFVSj6FgTCElVakh71CGTiR3yYohh4xQWrSaUqz3AW6H89VaM5
	x6drE2n02YZSBeSAqRIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlW-00000000Ket-2cvI;
	Thu, 17 Dec 2026 20:07:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHlV-00000000Kd7-43LM
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 20:07:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67964605C4;
	Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368261F000D9;
	Thu, 17 Dec 2026 20:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538069;
	bh=+kFrwcaorBNCyNGyIRG+FoCR13fF+2jgq355Im/JbyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=joDQHYMCj4/9Qfp6mBdZ8lSu60KOFyurbVhODb4LHUKg+455AK1fH8K6CD4WYgMaf
	 RsCkvsPWPnFH3CZw/PltBT1784DX6vvPpVmweSAnye1xAgnJkIr3K5kUdGn0t405bA
	 DQygKqrEvXahJIgqq5rv9OEbWxWcK96XldRkI8aiTWhdPQwtwhxY5jPuMQ4BEhxfra
	 8l3gq2uEfGQWv3Rh6jLwGiR5n8BqUC4/TO1oEFsqwlO1vZ4gDRk4FYxRcGhMsOOpt7
	 tXeLNEixUKBTD4bPnKObWGYxqOlvOSTrtn4/prfpf5QeLkHgFjE90Ng/TesudsmDrf
	 fsfDYEV0+lcxQ==
Message-ID: <sashiko-outbox-276139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, kexec@lists.infradead.org, "Phillip
 Lougher" <phillip@squashfs.org.uk>, "Pratyush Yadav" <pratyush@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, "David
 Sterba" <dsterba@suse.com>, "Chris Mason" <mason@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Michael Ellerman" <mpe@ellerman.id.au>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Dan Williams" <djbw@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Vishal Verma" <vishal.l.verma@intel.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Yoshinori Sato" <ysato@users.sourceforge.jp>, "Rich
 Felker" <dalias@libc.org>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Lyude
 Paul" <lyude.paul@maintainer.cc>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:45 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 26-patch series:

- Patches 1-4, 6, 7, 9-12, 14, 16-19, 21, and 23-26: no issues found.
- Patch 5 ("mm/memfd_luo: mark restored memfd folio rmappable"): 1
  potential issue (1 Medium)
- Patch 8 ("btrfs: use btrfs_alloc_folio_array() for folio alloc..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 13 ("mm: add PG_folio for rmappable folios except hugetlb"): 2
  potential issues (2 Medium)
- Patch 15 ("fs/dax: set PG_folio on a fsdax folio at its initial..."):
  2 potential issues (1 High, 1 Medium)
- Patch 20 ("mips/mm: use folio_maybe_mapped() in aliasing D-cach..."):
  2 potential issues (2 Medium)
- Patch 22 ("mm: skip rmap operations for non-rmappable folios/pages"):
  5 potential issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 5, 8, 13,
15, 20, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com

