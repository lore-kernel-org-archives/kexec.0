Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604B2606A322
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 21:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oeW3cjD9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ8Q4pls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ao4S7rh4MwQVKKq75Tk9+0A2RM3DbrCIVohDZ2KzaEY=; b=oeW3cjD9wom05ggbIpb/rSqxdd
	s+SXMeVyKYMbECRVS8q+2vJ+fbpXuTZWfyvxdbYBPFp91d2l7DqOHt6DTam1GCB41iHBXyj4nsg2U
	lc+gDaIx8vveSQmAeXx7cbdrcWnoAcMWqJpgUF1RGzYJScbtvkcCyJBF5PLu29fWryJNqSuiKoxy4
	/eiOC7Bld+vbKhYrmzE9Zoqqy8cM1STbOJVcazcah2NBvH91R8hnscS/7GZsjVyFjzyVfJZcC/jb6
	exjfCx0bahn7rfNWSawJrSLlfaNiHQSdw/wo6i7MbfRV4mJzyLXNbvsd03vZYBD+J9gbzNqeuQoc+
	GSqvrneg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaXA-00000001VMi-06UN;
	Fri, 04 Dec 2026 21:09:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaX9-00000001VM2-29FS
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 21:09:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF5EC41AC8;
	Fri,  4 Dec 2026 21:09:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6E21F00A10;
	Fri,  4 Dec 2026 21:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418574;
	bh=Ao4S7rh4MwQVKKq75Tk9+0A2RM3DbrCIVohDZ2KzaEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WZ8Q4plsL360DZqtSDyaZNqMUAxkO4HsnesOSRifgE7LwCClhg6GkZt46eRBgLdJt
	 clEticcDUZw8fo7MKlKtq4Z5bmDoE2UXQsKW9iZjykIOTaqQ1ovDpeAT7yg34tIz6Y
	 kWIkjveGmEmSMS3me4D/Qc8PFVp0oH+3Ru/LL6g3Z77+fSabe53FWxZ2TauzKaGuak
	 5KC/BUQ8DDzs1y+8oPM65v6Aq6FXjvX3Je75Bpaz5EOiQR1TxHRKEzl7Ciyb/uYsfz
	 qnYTYQeIYqV4U+tCmW0nN+fuSTwM/T+W9J/D2aHu4jHo5gZY2mz9Lkml4I3qwcGW/y
	 sk4yU22VyMHtQ==
Message-ID: <sashiko-outbox-250666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] crash: Restore 1M crashkernel offsets on x86 and
 report misaligned ones
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:09:33 +0000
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("Documentation: kdump: Mention that the crashkernel o..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796416344.gi=
t.chris@chrisdown.name

