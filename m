Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2B7606A330
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHuuXTav;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcCCjN4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=; b=kHuuXTavn+LplI
	/KF2t2v+F5lspaAttL7rDClfvADw9G00CLYtkSzGX9+zbPPU4s7IRhlyG/vCndtA8DCnP+HGcOfMb
	niSh7GQ6iu+fxFRmdLYpdrGkTYVn4lT1pFvBW1arzx5HPYfZWcSQU/Wb5qhB0BHdsJfkCbYWJsC0c
	hZwILVO7+hpI+jrhBqeqOyP4aexD2F3o2lFMIjv4rV/8Vq/HvDEo2cXsMw2vspJZ4Ew/W8rm/FudE
	1VsTsC0QjWKKgsrOICPF/7XVm7e+mcnU5TJeTSC1eF0K8pOLf6hKV+64HqcNIvKHh7RKJ3J83FU7u
	PJOQBay+MNbr2i4PbZZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHy-00000009FxN-1RmH;
	Mon, 21 Dec 2026 21:51:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHw-00000009FwQ-3Z9h
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 21:51:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E74060E4B;
	Mon, 21 Dec 2026 21:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C739B1F000DD;
	Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889883;
	bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CcCCjN4vb84clQfnhp2+YGxzBJoOJ8IDJbT+nsZDvkCYuMhhlwkb/OdjOgMKsq4PY
	 dgiTkAzEXifcpkVhr36UqRM/RaFRGPE+LSu+5SFz1Z+eZVcFGMuJ25mNWHTbMAV7ol
	 SlITOOlKTc171/ggKkCvS0k1h23mBnpW0DuhaHib7513DSMNO9EZDTlJgY2kVLguHe
	 ClX3PJc7J+74UDio5kyU3eRC5KpWuSknr7V28Z4Sne0c0eZTpwgRicUN91cPqxHChf
	 4eCKrG0LXGLJJYAGMBPzGHk/PzdfP5/puVdpf7vBGN3aTNcMIyeSH4EXJORjAxzMIq
	 Cv6QoGuNUAhjw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be
 added while preserved
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261219104039.40070-3-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
Date: Mon, 21 Dec 2026 16:51:18 -0500
Message-Id: <179788987842.2593083.8933576121192547386.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=716; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=cyl6o4einkDLUzOmtIg7we+SZU68WdWFG8s4t097Lrk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZ9YGJ/Z0TLZGfKKThoS5GL+QWevyBUq3gSJl
 /WL0KZTKKSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymfWAAKCRC7dyhM23N6
 3nPVEACKmtW5OiEwHY4LDLwjhUJnGtjScjLZ6WZgmOZPeeAWeeQPzysO1n2LUr5Ive0L8iknkfi
 ehQlp2oZ4PkEhEwfZBt3coL99nJwziAvIYJJsIKsp+QSulQ0jgwhR347NipfMZtKa11M9tmc0m2
 mcr0dKXIxjx3fa2eAvMfs5wq3hj/gFoRKLP6jO3Elre4DVeoaMQqro4pUt3Ou61HQuHNVL/Xvq/
 9qNFrntMXB2rEkoA5tFbTF15Dp8U/JX7CJ6HeTQrTd5QVD19ObxKn5Xuy6iZH9uknAsWoJbtURg
 u81UbdgD+WZdZ0K8vC1RA7SHlQdm/zVguv4EySZE0Wox2xZJke/WCrWMbLH4ffSrSMtnpsttvgK
 00p//CNpr+7x056o1mfvJSLHanpE1ABkJ7iz1k5tuCCAQBlBXNLaVpjGYeakyeCl5+zosELDFtE
 KGbxkahTUYPL9FAXPHgH/S7Dw/Kb3zaqXvgbXMR/0bE/rVZ7cOTHjFMNDDz6+reptxDb7VscD8u
 iYYQpkHuTKeV3LpFNXRWmwVMjxkOyQORqZ0ZrSO/I3Nv3rYSdsLmQF1peDHDOtMQNt8zoUjTPPD
 CHGnpotMtODuJQ0OzaQg7wgrA37JU27EjAGhyBf7oQc8+Ar6pnhHphYV/mCU6KaXg4GSiWJTUNv
 H0xSJHHS2W0kTVA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,

Drop the first sentence, it isn't needed in the commit message.

> adding a new seal must fail with -EBUSY; re-adding a seal it
> already has must succeed as a no-op; adding any seal to a memfd
> that already has F_SEAL_SEAL must fail with -EPERM, which takes
> precedence over the frozen state.  Sealing must work again after
> the session is closed and the memfd unpreserved.
> 
> The test creates its own memfd with MFD_ALLOW_SEALING instead of
> using the create_and_preserve_memfd() helper, which creates the
> memfd without it and thus unsealable.

Otherwise:
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


