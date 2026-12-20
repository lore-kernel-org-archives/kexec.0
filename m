Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B122D606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 16:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPtrIGVp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZV5jcCIT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e6qePFkuDQOvue6CXhWei5SZWwosS9KfoOP/IgtWawI=; b=uPtrIGVpEmE6nT
	Sb6Od6IONWPJmrGCLzjT5vwi/+3DZRH2X0CHICuw0voZGt3O+RIWTQX2StmzX6GAv+UkDLsoPSnvr
	t/P+x1MC8I8YLeTBospTrL5NWYBiPmldEuswXG+AtTntBvvfi3WY2c0Azsp3yjKJS/OiLCmjnm3TR
	dvjaDKvmYKYmbeEPDegbPSOmt4QMTJk4rq0hRzN2j3aX8eI4YjrCMUG7Wp0nFapMsr+21Cv4MZwOl
	kWyCm2mvWwzvdLxR7IofTz9Okaq86ikD8iRNnMB9lFbAKoLD8xyhixvg+FJ59hzOnq2rWMarj2j7E
	0/k0qhgbEgNkp6WuGqnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK5i-00000006Zf1-0lzq;
	Sun, 20 Dec 2026 16:48:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK5h-00000006Zev-0wLM
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 16:48:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00B6A400D0;
	Sun, 20 Dec 2026 16:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77ACB1F000D9;
	Sun, 20 Dec 2026 16:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785336;
	bh=e6qePFkuDQOvue6CXhWei5SZWwosS9KfoOP/IgtWawI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZV5jcCITL4cKB+QbemOYBQ09wYu7Awd479BYtnJjNE7libBRbmlGlrit0T2zOKe4g
	 wrbz6njI0Z2nHOEm5ro+LTlLxj3h2/nS8ltL7vwSbGeTSYL4LXzSQgPnAgRcesndMq
	 +Up1tAboQ9lIsGbew7ygk+ayfFRkTkYz7EzJ6R9cg1AP3cqtEry9DYELweGGHMCU8h
	 +A3kkEcVmKnzMmV5maMd9kBFa4c5rTsDfuYaq+9xDDImNkz1NfwjIiyY5ejOkS77Bb
	 e53Xka9KkaI9tXYrd3MepZs6wt2h8jD7WByfa+kkMTYO6MqXgCcFl7WP+EcZ624HPk
	 RjIbmN335ePSg==
Message-ID: <sashiko-outbox-280522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] liveupdate: Don't leak FLBs whose files are finished
 before retrieval
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, kexec@lists.infradead.org, leotimmins1974@gmail.com, "David
 Matlack" <dmatlack@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, kernel-team@meta.com
In-Reply-To: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
References: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 16:48:56 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] liveupdate: missing Signed-off-by trailer matching
  Co-developed-by
--

commit dc2461ab4ce50668facc74b18b57475b57c54074
Author: Chris Down <chris@chrisdown.name>

> liveupdate: Don't leak FLBs whose files are finished before retrieval
>
> An incoming FLB's count is loaded from the previous kernel by
> luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
> reference before it retrieves the FLB. If nothing has called
> liveupdate_flb_get_incoming() by the time the first file depending on
> the FLB is finished, the refcount can underflow and we never call
> ->finish().
>
> Nothing in-tree hits this yet but it seems pretty clearly wrong.
>
> Leo found this in March and Pratyush posted a fix which retrieves the
> FLB first [0], but it was never applied. Since then the count has become
> a refcount_t and the retrieve() status is remembered, so let's do the
> same thing on top of that and retrieve the FLB if that hasn't been tried
> yet, then drop the reference.
>
> Link: https://lore.kernel.org/r/2vxzmrzlfq4e.fsf@kernel.org [0]
> Fixes: cab056f2aae7 ("liveupdate: luo_flb: introduce File-Lifecycle-Bound=
 global state")
> Co-developed-by: Pratyush Yadav <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: High]
Co-developed-by: Pratyush Yadav <pratyush@kernel.org> is missing an
immediately following Signed-off-by: from Pratyush Yadav.

Per Documentation/process/submitting-patches.rst, every Co-developed-by:
denotes authorship and must be followed by a matching Signed-off-by:,
which scripts/checkpatch.pl enforces.  Either add Pratyush Yadav's
Signed-off-by: right after Co-developed-by:, or drop Co-developed-by:.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/84f7907575eb8f7276d=
f16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name?part=3D1

