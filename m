Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22A7606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 11:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ccfEPZsw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGEPZzK/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6MLcbHxci4zWO/+fi4M1NStFmc+Fvwd2Qs5rOJlpS8U=; b=ccfEPZswgckq43
	R9mqtbb3QJEgBPeQ/R4qbRsWGx5YuyQOK3H4mowmxc0RY9ENYejV5oB6Fjhi+3gW3a65JKmyvublh
	N9r4jZo3mzLsiPnASxI7Z0x+Yjga78Gr+aDwhh3IKIhhilmdeykdFrC4WZwFzEW//tYtELIdwWswG
	d90rJrgHfV1xSdsSrTFpe19aZXdgfctLk6Gsmit7nMuf4mY3nBDLxxmpnRG2HK4QUBR3ZnKcROBa5
	P/xSMHVTVE3mu1boctDH3a61MgVDdV87cP+SJBk/tVbelNPK4I5gwIRwOz83kMJx5tfNy3ghAqfMy
	D9HopDzjMQiwVD2PquRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPat-0000000HLvo-2Quy;
	Sat, 26 Dec 2026 11:05:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPar-0000000HLvE-0Y7h
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 11:05:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE84B43FE7;
	Sat, 26 Dec 2026 11:05:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A8C1F000DA;
	Sat, 26 Dec 2026 11:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798283144;
	bh=6MLcbHxci4zWO/+fi4M1NStFmc+Fvwd2Qs5rOJlpS8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BGEPZzK/pp65/dnwiu5y4P3noodHSXqPv5yvlSnMrniE9pgiML8HzoaykyM+WV6gf
	 HVs5yrZmrmW4DV92JGWRbqHs715i8ZTfcGNcKEBYxgKTxL080JCxSdHPEleQhc8mNo
	 vlClRSP+OZb7Dv533bIfuuFdCfRhGMZO5GKgw0W1u+rlEaRjv4JGbVtG0gfRz36a8i
	 njv5VldEsEdGiFz6aMapiYVR+e7sSCgI53FPM1HN5OJhjn9F5/DY+LHsJmBVOqRuAz
	 OrgOGVVxz0j+lVLcfkZwUmh32nXDwfSKnWYMXab2uuY0zCQfcAjkL+ZdanUDuAF7zm
	 QtPTbBcEDCFzg==
Message-ID: <sashiko-outbox-288835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] arm64: kexec_file: load EFI zboot images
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
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:05:43 +0000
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

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("arm64: kexec_file: add EFI zboot image loader"): 1 potential
  issue (1 Low)
- Patch 3 ("arm64: kexec_file: support zstd zboot images"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-zboot-load=
er-v5-0-7e98991a91d1@redhat.com

