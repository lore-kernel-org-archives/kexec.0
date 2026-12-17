Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93104606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AY2eyrYF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDY87dLM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wLO/WW2Yw7seEij61+jIt6yec8unlaJZUDej0YjFHF0=; b=AY2eyrYFH+J7pa
	L6PNyDYCX4xazFRyyo7nAWTyZsRmownw9FAOd5trih3Sby+Ug0BFBAkm76H3IMDgRquQ5/fUC3njm
	DSXnOfcGOTCSzTrasoyZsrYqAuIVppLM3YTznbbtf6RVN+kWjtMmsbkpaxfNJOC/qk6vHXDDiEqme
	6YqLlF9P8YxlsQeHsPXbXMXUDGs3DA0yWyhQ7djvkQNCNNzwHBcfS1/gg8nOPcWDv1/FmdB0tAQ9Q
	dp35XzDvOCOdZbFShol2r6A+M/xd4LllYIsVqoA7ZteFzb3tzzsGbO/Q0dS54AgBWwkvT2mzN0ooU
	tsGJJOuvmuob/PJljm8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBDT-0000000GqJ1-1M2Q;
	Thu, 17 Dec 2026 13:08:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBDS-0000000GqIY-083j
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:08:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB6B041862;
	Thu, 17 Dec 2026 13:08:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92931F00936;
	Thu, 17 Dec 2026 13:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512893;
	bh=wLO/WW2Yw7seEij61+jIt6yec8unlaJZUDej0YjFHF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UDY87dLM81xHdxPkvq5FBw+zaTYEI8hboirn4LAcfldfNlimabTm7IKnrLrLJQO+W
	 +qGgOjrdsKi7oV00d1s3FeVGxpOODEOUb0oH8OFOrB3+vaVwZGhlpwvdS2ffvTQT6o
	 WtSypV37Ounpq2tQNl1Y9sY5pcecw4ab3dbNCGllpRpjZ3jHyGdE/hfjvhP4LkqjKY
	 WkeI4lx0Ny0L5WYtW3EXW6HFbpiFUilcuMGtMz1P/0kI+bB2zGPNTrgZpz5TXv+ASm
	 9lHEk7vwNNR2aIV9SMEPL8EwaX48RXEgOX8bqdEc2orsvf4BNfqt/K/2l7Y6emUUvk
	 Flx6mmqHDbn6Q==
Message-ID: <sashiko-outbox-275298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] arm64: kexec_file: load EFI zboot images
 directly
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Chris Down" <chris@chrisdown.name>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:08:12 +0000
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

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("arm64: kexec_file: add EFI zboot image loader"): 1 potential
  issue (1 Medium)
- Patch 3 ("arm64: kexec_file: support zstd zboot images"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zboot-load=
er-v3-0-3937e270e58a@redhat.com

