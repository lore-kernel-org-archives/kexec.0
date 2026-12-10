Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A40606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 20:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nz/gh8cS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IwVvJa3B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=; b=nz/gh8cSm1BSs0poRVOmqC6vHf
	MolCzgxYBTq1aoFjbXB/6gj+5D4Lxr6yk0W6byuvKN/E37wG9G7rM0NBhhJwbFjty0ArphRWsYXGY
	JfHYaUy0DiJJwf4kMhONpEqkqk5s33ygZt3onmok6Q+y6ZdVCe9s6t+ZZGWw2QEYRDh1XZuWLHPG8
	4jouYoopjYM5p526s1QA3PbTQA9yq+J7O/aQYeXG5tG9A0XwDg5i1jv6yMTeqk1X34Wu/UkP8OqpJ
	F1pVUaH/Uj5oAC0JM8JzJo03Ah/ZFwCKcsPb9JWPrfrLM4HoeW+qoHo0gFA6yYZy15/8OqyEZ1eTM
	2c+4SzjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkss-0000000GYD7-00XE;
	Thu, 10 Dec 2026 20:36:58 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbksp-0000000GYCD-0RWO
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 20:36:56 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce17949ca90so201490a12.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 12:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796935014; x=1797539814; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=IwVvJa3Bpq18PF+QWAhe7xpjQdx2i7m6w5WityI0n4AL5jYhVRZ9tuqZyOEKFJJPVy
         YNW0cmJYOwfgkKhKXNS2z4qM7I+PFS/EJI+46ZfqDqs4tB/boUkGYSOFfpHq4rLMt9rl
         9Tp1FCTSopwLcUrpAVbLnDPkQz8QPd4Sy3dUcdW1Na9jO/zqAoSgjVgmklRaoNgGI4O8
         +wz/h4ZQ6BE8LbWu7DFIbM9CtHuGOqdrB3p8HpW9IpsxB31B6VXTCZMZpq5pK6htizom
         RXLXgXDB4Nr9ZwVsEWBCoNAj0yqVjiLiSmZ5/ATSe+BXdFxoLuJgPQDMxneh3h9lbhZ/
         aXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935014; x=1797539814;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=XQHpJWQHpNQLyTyS9X72TOfyWWRYs3neXvRj5G0CZOpljL4iw2rhO94hMxVXOO26P6
         3I7oy+keSvwRG8SDHH0XDrHNmNvrdBR9dPZoRoifV0F4Mb+g6gJiBhK2jxk9Or7yE+oe
         CBcNPxcAv+ysgacXAgBTHFdDq5xi89E3wAnfkhI6gltlW/6E2/cA/P8VQpOUOSrXwDVE
         9dydrjsymgSzWvcwPjggEuV9/ArVYSib44Dtq1dWN1OGyH5UpgaEkea588AGiqrfJ/6A
         uFNrEMH84BBkgxzKkj4Rwkd24wJEyUfhC7846H2v1VGEW/bueYNcjJTR083f4ICeNlFb
         0sbA==
X-Forwarded-Encrypted: i=1; AL+hErG8KuO7v7wtheFlN98btVeGjcP26K7JPYlafzrRiIswBgjU5QaKPlVB8hBbieat2BGcTdNHkw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8DKD/2SL9NsLLMC9PPbFK1KM7ZBdadrWiEWAcziLcEsxKuRui2
	b2ev1vjoCsg01gW1dzZ/dzXLBAqeEt6/9t+NNUB3nEfiepbwDX5P6OoHA/J0ns9Dzqk=
X-Gm-Gg: AZFdTZdUkyQbni75aZqf81ijVp+UrffvwTwXnAoPmMzGH7oGiqiTF6O505t668+9NzJ
	J7y9aF3FimBwzUyDUXlTVYg15ZKHbBwFds/0+3x+3xHjVeShvt1FDd5t7zunTt3b6/z6Ww6Q59J
	NHuLxff1AVCDo6wVFYDAyw7q+QGOp2vUN4wqfrL8LqbV2s+gqwMZhpzREV4IM38coeTvwjxBkRk
	9Ay/fe2VGUvKX41LKqy80tnzehLZPruE+EgOYKIm/G6aL+FAy+2SpWFNKoqLqTG6+SJdGGosfq/
	iyzG9VPPQxG6ldQYcedNhx818Qy63sg1no4hMCihipz2Devmd4Xg0YXew6ak8IPU5DjeVK3vNYq
	Qh7C3/nNCmnyqdWc970UaEv2G2yIEvFW+N32kEHgzB3ZCylwFlb9bqEatMJh5hsbXvkFu4CA0Dl
	iAmmEX6Jys6+DzCoR+Q4goR1l6nTCRR/wToZI9KRotrL/ZGCOjHnVN3wyInhDKafKiCwtVS3zH+
	ImOkEjig1VLUFcEti69JUijXggwaH1NFyhz/1IWLZYi4IsHJRHIiAtpIVK7/vA99uz6kMdryu3O
	3T9D0cV/dvWyN5iKu54fleZ77Q==
X-Received: by 2002:a05:6a20:c903:b0:400:3d5a:46c3 with SMTP id adf61e73a8af0-41f336cdbe8mr375392637.70.1796935014126;
        Thu, 10 Dec 2026 12:36:54 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195be3b29sm98336a12.3.2026.12.10.12.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:36:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7ho6asnbpj.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 12:36:53 -0800
Message-ID: <7hik10na8q.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_123655_143084_4F29ABF8 
X-CRM114-Status: UNSURE (   8.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> A SiFive HiFive Unleashed A00 still hangs the same way with the series
> when built with clang, but works with GCC, and also works with the
> clang-built kernel when its purgatory.ro is swapped for the GCC-built
> one.  So there's something else in the clang-built purgatory that the
> FU540 doesn't like; still looking into that one.

Correction: it's not a hang.  The clang-built purgatory on the HiFive
Unleashed is just very slow: verifying the sha256 of the ~42 MB of
segments takes about 3.5 minutes, vs. under 15 seconds with a
GCC-built purgatory

It looked like a hang because my boot test was only waiting 60 sec.
With a longer timeout, kexec_file works there too with patches 1-4, so
add the SiFive HiFive Unleashed A00 to the list of boards tested.

The slowness is unrelated to this series.

Why the clang-built sha256 is so slow on the FU540 needs further
investigation.

Kevin



