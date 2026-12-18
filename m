Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D133606A32E
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 09:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bbfRMiF3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2ChMmQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o1N8Wg36d/s+No6G7tnDKwCL/33Zl+hf1CqkGreKY9w=; b=bbfRMiF3+JMkHq
	3DiA8wwq1x+20cuoO4Jc6LV7cAMU8CIZPND5on2f9GgwwYUuC2oGM4duOoMhdUScYnVhYjmHj/VpM
	IxkDy41LydkuGgZIhAuvf4F7EsbG7hBxDKI+/BkcDgVvZGYCgCADWIivzcMXU9gTxg276X1NKeHTg
	+IQQkDuMCIC1IG9opBJVVxRWMAKjx7sOymcJIMOE0A1g3JiWq+K9fr2GCRGqPrFquXI32eFBenGeZ
	eGJKVHzsWuoDyheHuxhq7aM174pLT0d+XCIHQ0YkR7Bl7brbBZx9mXYuq6K5sw60y+8MpEJrKb75q
	F0+riCgXhtXO10oBFfTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAr-00000001mp0-3ZZQ;
	Fri, 18 Dec 2026 09:22:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAc-00000001mn3-2rUX
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 09:22:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2BD17450E3;
	Fri, 18 Dec 2026 09:22:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685BE1F000D9;
	Fri, 18 Dec 2026 09:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585754;
	bh=o1N8Wg36d/s+No6G7tnDKwCL/33Zl+hf1CqkGreKY9w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z2ChMmQtV5VDyiwdZF3hbaAkGYBRfwTTN3Wi1mK2eiVkHKMAyvYN7X/eodHgzHhvY
	 YIhKQTCMT05tR7lX58G5ckZkL2GVLyLxKsLLq5O/QAWegEwiFgUc8Gq1C6uZgux0Zc
	 EHmgUhSmI1JIvB0goXtj/yAdLR1n1HkMdpCKHv2uCN2kl6GvxqynCEFt2mDEkcjdLg
	 fVYU/7XYNnjePkBPfsp+37WP5tCl/wdpGQipZ/Mi3YgSl6tdCW+/kBHQ5TsGDr1TL4
	 HktYC3gCPmTTDvwm8tTVIckApjbj2QR19/nL5Kx+HQEHYIXZxAWFJTYop41m1jgjSO
	 8CdrrAVO/rdfA==
Message-ID: <sashiko-outbox-277154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images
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
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:22:33 +0000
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("arm64: kexec_file: add EFI zboot image loader"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-zboot-load=
er-v4-0-40c431cd185c@redhat.com

