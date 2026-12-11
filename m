Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E151606A329
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KUqV84/F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkpNxZOq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FsfWV09+QCcnTTOYOJb55F8vG7el60rpoMF9YnH0Bow=; b=KUqV84/FMMnfoE
	BMr0tEuPHHCjcEA8+ufpmqW7plofEbhD8HAd7WuGelO+jVNkS+6/t/ECh1X/X+uSgE6e2VJjM4393
	S+ktTxme631TCA8GPTO0O6XJ9fGwq4B7DyHaStVx6spilS/EWx2iNGug8illjDzVWRrXndt22X5B7
	MdYczBJd3QP1yZxWwnc6sY0yr5J1zeKrOP0VaXLYJ+ZY9oZg8KoBcICJN3xVf+ye2vL1gVEKq/Euk
	68hx4mGC/Djn6bTDclboS3G7AfpNajhmTqR2Z9N7Kp076YUFDCupcXbBcsyiWrdtjSMugDibq9Wv+
	M2PAil2XC9X2JRLVtIOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby6v-00000000T0O-0vmm;
	Fri, 11 Dec 2026 10:44:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby6s-00000000SzO-28gx
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 10:44:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA387406CF;
	Fri, 11 Dec 2026 10:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E479C1F0093B;
	Fri, 11 Dec 2026 10:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985857;
	bh=FsfWV09+QCcnTTOYOJb55F8vG7el60rpoMF9YnH0Bow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UkpNxZOqyDhCY1I3e050uza22/2ay18PQ4GfKLDSvAa9jBi8wC9EVNaDOEwAPtBgE
	 WQmY6ovl4tg5CsmTxlV1SD92mkQk6ibvDczTHs8EEmdrysG6bcGAHeaUlWUeu8Bxcr
	 M+GrJSB+U9sU6TwITB3402cZjDz4Vb8KQmns9n3ATSAd2X+pfnW5zAdXzGGu5mMbb5
	 4D3lFndyVWzMmgzi5wzXiwNBLPVzDvrlA7V9ei6NVMXSapW6womQPasxyVcNUVmmKw
	 kbBUeGjC/cUxK0PsSBWwqhSgWWJq7NMZzLRCh0g1sxAFS2wESU/Dn9rJfwSJ47RCpO
	 ifT15AoCSt4Dg==
Message-ID: <sashiko-outbox-263136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "Avi Kivity" <avi@lists.scylladb.com>, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:44:16 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("kho: allow disabling KHO at runtime"): 3 potential issues (1
  Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v3-0-8ea70b1b94a6@scylladb.com

