Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE912606A330
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0UaoTmqN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqHY7o/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QaqwAaa1H+2YoV7OuMPgAK9iq+AXjqJQXRGxJrW8X9E=; b=0UaoTmqN7TQFRT2ICmK8+/LUPf
	/NcdEHZYIbnQlXYluQwsvvjso5gO4h/9ljt6DBXMdqbG29xaIOaBPC9MrFmYExj2OaL9BXIcV0Fvm
	GU88EtXNGHqgjcePZQVFMRnqmsmXENUSDV/7oQZiuzIN2liArqhrNnBEJ/DfZbu2d3O8O29aCxYPb
	MGJkbkZa5DUt7SvH6LG8Hi+58AiU8fGsyPQYX2+wxna+RtJeX/3PuswiGlb6PV1YzZn2raY2ACor0
	h8i0gR1e3penX/9qUSlGe5eh5+Wwneg6cnSfBh1xS1H36bCvkXxsmz1IEdNiYkhV4rxgCwwP6q7/v
	i9voDlNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYTP-00000009oaJ-1oZd;
	Wed, 02 Dec 2026 00:45:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYTN-00000009oZn-08Qk
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:45:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C36E60DAB;
	Wed,  2 Dec 2026 00:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59C51F00896;
	Wed,  2 Dec 2026 00:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172323;
	bh=QaqwAaa1H+2YoV7OuMPgAK9iq+AXjqJQXRGxJrW8X9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nqHY7o/2FlyoPw7BDYWikkpwgmi1D16XXb8ztw5uZCm8L1dnZxKKc8uT8w8cLdlXO
	 EaNhDBOGVqya0lbbNLTeEcK7zRHNPmYcxC9hYv5iY12m475qK/hW0foX356yE0rEcL
	 x8LJsoTttGjzOwsRUBPXA24uosvE921d9VcxrX8o5KZ7RXsFdyfru5ak8PiKsk5RSQ
	 G1O+uKEy5SsVy16tu3nlLOvQzkfB88gGLX+EiI2LIk6Bot3ehj5k7xa/H5wQPFDZ5L
	 E94jcpJfj/RWmG5ouPAdUczwkDk4EPytNPxHb/psvMRWizxlX5deCdC6KyCg2TYN9o
	 2N4iSsyrNe+hA==
Message-ID: <sashiko-outbox-244527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: "David Matlack" <dmatlack@google.com>, kexec@lists.infradead.org, linux-pci@vger.kernel.org
Cc: "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>, "Jacob
 Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Josh
 Hilke" <jrhilke@google.com>, "Lukas Wunner" <lukas@wunner.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Parav
 Pandit" <parav@nvidia.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Paul
 Walmsley" <pjw@kernel.org>, "Pranjal Shrivastava" <praan@google.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Samiullah Khawaja" <skhawaja@google.com>, "Shuah
 Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>
In-Reply-To: <20261202003955.3607156-2-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:45:18 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] liveupdate: null pointer dereference in
  liveupdate_register_file_handler() [1]
--

commit 342376e758785ba8c67f5c05baf9a2d35602079b
Author: Vipin Sharma <vipinsh@google.com>

liveupdate: Export symbols needed by modules

This commit exports liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so modules can register Live Update
file handlers.

> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f1..de6c7fe6f4fa0 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdat=
e_file_handler *fh)
>  	up_write(&luo_register_rwlock);
>  	return err;
>  }
> +EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);

[Severity: High]
This problem wasn't introduced by this patch, but can
liveupdate_register_file_handler() trigger a NULL pointer dereference
[1] if a caller registers a handler with a NULL fh->ops pointer?
The callback sanity check dereferences fh->ops (!fh->ops->preserve, etc.)
without checking !fh->ops first.

[1] https://sashiko.dev/#/bug/linux-0427ad16-7f67-4a5d-96e7-93d10ba13d6c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202003955.3607=
156-1-dmatlack@google.com?part=3D1

