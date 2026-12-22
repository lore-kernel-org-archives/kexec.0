Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320C3606A681
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 03:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cNxg8Nmj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktGiv2jX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxP6U6KraS+z8PkWkyOXT9r6uo0RZImMnDa+dkEH2Gs=; b=cNxg8NmjkNrPAx
	+SarT4ywnMgj08hYZL06a9/pB5G72aLs0cbn/cUrBIMUzuTdKpaOJez58XpvNmLp9QdsKJHyP2c+b
	tH20kCiC02KxXo6uh/10adjfzCKL4ZDLWCF8Rtj5TWb6iJy2RhJvT0NgcMplPc+FsvHzKchocs+zP
	y+bqbqN8jC36lBl0e6sS6t8wcSXvBjzZ4sFTrdcvetaxHVydvzNQlkWS8hVUNVbl/174lnGeSPxk3
	NRXDMRYphKHZz44bJy1VEZ79Xw42z1lLdk5DnmqTdUiiAlp+QnbIOEIVenCmoyQCy6UL0MMq+Hwqu
	7kQmgMywp4X8dvNbnMqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqg5-00000009aq1-2WLT;
	Tue, 22 Dec 2026 03:36:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqg3-00000009apl-1w7z
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 03:36:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F3CE40D8A;
	Tue, 22 Dec 2026 03:36:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5BF1F000D9;
	Tue, 22 Dec 2026 03:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910598;
	bh=gxP6U6KraS+z8PkWkyOXT9r6uo0RZImMnDa+dkEH2Gs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ktGiv2jXp9suP3Uk5OKSy1u4mRcOeaEE09eS3EDTOvago//vR+AcGHPh6o9k2cVcC
	 cI+W++Ux6bD4AFvBsPIE+ThmLutLfRnKphnYKcwgS5VkawK8IYbi8scvYcJGF+yBYR
	 qlFLyQtKBu3LdO9ZgTK3KwWVaHQEYvl92/kNDaVyISTzymPsXp8A2Fj5LC1daR36Lc
	 xanlCJjWlw2kiRBNDhYwcZ6v616PxEyuCkbpCJwQjM8DnA/zkrpx2/0akekch683A6
	 AoByCxh5Ys7AtMvaQSOtt2fMWsiuaP0HYtYPyJVHZIQba0W7UdFr3yhI1URjK1oVrL
	 VIN0ridZoQsIA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel-team@meta.com, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
 <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:36:33 -0500
Message-Id: <179791059379.2593083.4269672524436675885.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=503; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=LSMyy0z70ylhLF8Pzp5S4cfWMD/lAJX9rS2s6EAqCHc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfBDFYwqLp7MazM2FkFoamHIKLNYSTQ+YArmz
 u8avalUqs6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynwQwAKCRC7dyhM23N6
 3kq1D/9wrlHsxdd3NKflq+eXX2nVMqkfs/+GgFe82tnD1l+QfTyFqNnroO5DloOPM733YgW48On
 VKRwG2Sf3xV5yef8C5xS+Mla9Z5Ha8DnjVrHCsE/YIEM9JDagAz2VUB9ttq9r4U1Hm11UvRavde
 JdHIpOdowdqUwGtAoQbcVwqRpXBMALcxMf5aZM82nysKEQ1i8dVJgLq0SVAo7KmwSy7wkOI0gEv
 yGEajrqHpgo9YkmWVX8rU/jEAzmIDeU2OFsED+MvZCTU/LXKVh5pK8dtJsqCWxPlhMNa8zNfwHL
 Kz9T6ndmZ8PZGtUq2gFPF/LZsOd7piJP2GJLAUq/+MML6ikzT7E54Hv1hwO+KL2uYSq+WcOoFf2
 c3CGYfEzo8UyAlAQKFL3zowB3lmmOLM47oteM9rEEgO6AXWjIWoOsd8Nch2SkUVWYWv4Scm9b9l
 QZim07fe799A0TY3/bK1RVuuI34Xs0w+WIL6kp7KndVaway4FnY7iN1+Mu6ebiDG5dixlMgxX9+
 Y27jE0khonXCULVoZhG2+qqkMhL1kE0w0OwKW3ZGRiKUxGIfQsJWuKl1qDR6/3sXCmybCE4Y4zv
 /64vZFsQYVaWTZ+NAwF0cSDDGC1lyQkQwfV8Zjo1huw8mt1GX0JWHKSbVpJBl9PYWxWDMD91Nh8
 u+gWdxyo9/+1UBQ==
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:38:11 -0500, Chris Down <chris@chrisdown.name> wrote:
> Since x86 moved to the generic crashkernel reservation code in v6.7,
> crashkernel=size@offset fails for any offset that isn't a multiple of
> 16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
> easily have over 1G of free memory:
> 
>     crashkernel=256M@1000M
>     crashkernel reservation failed - memory is in use.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


